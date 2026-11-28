"""Deploy verified shared WordPress packages over explicit FTPS."""

import argparse
from ftplib import FTP_TLS
from getpass import getpass
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path, PurePosixPath
import re
import ssl
from uuid import uuid4
from zipfile import ZipFile


COMPONENTS = {
    'wp-main-theme': ('themes', 'style.css'),
    'wp-store-catalog': ('plugins', 'wp-store-catalog.php'),
}
SAFE_PART = re.compile(r'[a-zA-Z0-9_][a-zA-Z0-9_.-]*')


def build_plan(directory):
    manifest = json.loads((directory / 'release-manifest.json').read_text(encoding='utf-8-sig'))
    packages = {item['file']: item for item in manifest['packages']}
    plan = {}
    for component, (kind, entry_file) in COMPONENTS.items():
        filename = f'{component}.zip'
        data = (directory / filename).read_bytes()
        expected = packages[filename]
        if len(data) != expected['bytes'] or sha256(data).hexdigest() != expected['sha256']:
            raise ValueError(f'Checksum or size mismatch for {filename}')
        files = {}
        with ZipFile(BytesIO(data)) as archive:
            for entry in archive.infolist():
                name = entry.filename.rstrip('/')
                parts = name.split('/')
                mode = (entry.external_attr >> 16) & 0o170000
                if parts[0] != component or not all(SAFE_PART.fullmatch(part) for part in parts):
                    raise ValueError(f'Unexpected package path in {filename}')
                if mode not in (0, 0o040000, 0o100000):
                    raise ValueError(f'Unsupported file type in {filename}')
                if entry.is_dir():
                    continue
                if len(parts) < 2 or name in files:
                    raise ValueError(f'Invalid or duplicate file in {filename}')
                files[name] = archive.read(entry)
        if f'{component}/{entry_file}' not in files:
            raise ValueError(f'Component entry file missing in {filename}')
        plan[kind] = files
    return manifest['commit'], plan


def deploy(args, plan):
    root = args.root
    if not root or not all(SAFE_PART.fullmatch(part) for part in root.split('/')):
        raise ValueError('Use an account-relative WordPress root, such as public_html.')
    if not re.fullmatch(r'[a-zA-Z0-9][a-zA-Z0-9.-]*', args.host or '') or not args.user:
        raise ValueError('Apply requires --host and --user for the target FTPS account.')
    with FTP_TLS(context=ssl.create_default_context(), timeout=30) as ftp:
        ftp.connect(args.host, args.port)
        ftp.login(args.user, getpass('FTPS password: '))
        ftp.prot_p()
        ftp.cwd(root)
        wp_root = ftp.pwd()
        for component, (kind, entry_file) in COMPONENTS.items():
            ftp.cwd(f'{wp_root}/wp-content/{kind}/{component}')
            ftp.voidcmd('TYPE I')
            if ftp.size(entry_file) is None:
                raise ValueError(f'Could not verify installed component {component}')
        destinations = []
        for kind, files in plan.items():
            for name, data in files.items():
                path = PurePosixPath(name)
                directory = f'{wp_root}/wp-content/{kind}/{path.parent}'
                destinations.append((directory, path.name, data))
        for directory in sorted({item[0] for item in destinations}):
            ftp.cwd(directory)
        for directory, filename, data in destinations:
            ftp.cwd(directory)
            temporary = f'deploy-{uuid4().hex}{PurePosixPath(filename).suffix}'
            try:
                ftp.storbinary(f'STOR {temporary}', BytesIO(data))
                if ftp.size(temporary) != len(data):
                    raise ValueError(f'Uploaded size differs for {directory}/{filename}')
                ftp.rename(temporary, filename)
            except Exception:
                try:
                    ftp.delete(temporary)
                except Exception:
                    print(f'Could not confirm cleanup of {directory}/{temporary}.')
                raise


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--packages', type=Path, default=Path('dist'))
    parser.add_argument('--host')
    parser.add_argument('--port', type=int, default=21)
    parser.add_argument('--user')
    parser.add_argument('--root', default='public_html')
    parser.add_argument('--apply', action='store_true', help='Upload files. Default is a local manifest with no connection.')
    args = parser.parse_args()
    commit, plan = build_plan(args.packages)
    print(f'Release {commit}')
    for kind, files in plan.items():
        for name in sorted(files):
            print(f'wp-content/{kind}/{name}')
    if args.apply:
        deploy(args, plan)
        print('Upload complete. Check the storefront and record the installed commit.')


if __name__ == '__main__':
    main()
