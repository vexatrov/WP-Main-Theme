# Deployment

## Hosting

Use managed WordPress hosting with HTTPS, staging, automated database/file backups, SSH or SFTP, current PHP, and an object cache when supported. Each shop gets its own database, installation, domain, and secrets. Do not install caching plugins by default if hosting already supplies caching.

## Release

1. Back up the live database and files; verify a restore method.
2. Deploy a known Git commit's parent, WP Store Catalog plugin and appropriate child theme to staging first. The package script makes parent/plugin ZIPs plus `release-manifest.json` with SHA-256 hashes. ZIP each actual brand child folder separately, preserving its folder name.
3. Follow VALIDATION.md with the site's actual plugins, payment gateway, catalog, and shipping configuration.
4. Deploy only the intended theme directories and this repository's catalog plugin through the hosting workflow. Do not overwrite uploads, configuration, installed third-party plugins or the production database with staging data.
5. Purge page/CDN caches, check browsing and a real permitted order flow, record deployed commit and date.
6. On regression restore the previous theme release; restore database only when an explicit migration requires it and preserve new orders.

Exclude cart, checkout, account, add-to-cart requests, WooCommerce sessions, and authenticated traffic from full-page/CDN caching. Verify the host's rules, including custom page slugs. Use payment sandbox credentials and disabled/search-blocked indexing on staging; prevent staging email going to real customers. Remove production indexing restrictions at launch.

## Local builder releases

Iran Ink Market separates builder access from content editing. Its builder packages changes locally, with a dedicated receiver for limited theme uploads and the hosting provider's cPanel tools for broader file operations. Its separate management API handles products and articles.

For these WordPress stores, prepare releases from a local checkout and send them to the host using its existing WordPress dashboard or hosting control panel. A repository push records the source. It does not trigger a hosting connection.

1. Run `./scripts/package.ps1` for the current committed parent theme and catalog plugin, or `./scripts/package.ps1 -ReleaseCommit <sha>` for a specific prior release. It writes both ZIPs and a checksum manifest under `dist/`. Package the brand child theme from its own repository.
2. Back up the target. On staging, use WordPress **Appearance → Themes → Add New → Upload Theme** and **Plugins → Add New → Upload Plugin**, choosing replacement when WordPress prompts. Use the corresponding ZIP for each component. If uploads are restricted, use the hosting provider's authorized package installation or file-management tools.
3. Verify the storefront before installing the same packages on production. To roll back code, reinstall the prior release archives. Restore a database backup only if required and after accounting for any new orders.

Use authenticated WordPress and WooCommerce content APIs with separate credentials for product and article workflows. Content credentials belong to the store and should be kept separate from hosting access. Custom catalog-field automation needs its own review before use.

### Local FTPS automation

Run `python scripts/deploy-ftps.py` from the shared checkout after packaging. It validates both ZIPs against the release manifest and prints the managed files without connecting. For an authorized staging upload, add `--apply --host <host> --user <user> --root <account-relative-path>`. The script prompts for the password. It uses explicit FTPS with certificate verification. The default port is 21, and `--port` selects the provider's configured port.

Both components and all destination directories must already exist. The host must allow protected data transfers, file size checks, and renaming over existing files. The script checks directories before it starts writing, then transfers each file under a temporary name and renames it after checking its size. The release as a whole is not atomic. Use a backup and test staging before production. Extra remote files are retained. For an exact rollback or removals, reinstall the previous ZIPs through WordPress Admin or use the hosting panel. Deploy each child theme separately from its own repository.


## Read-only staging preflight

After deploying to a real staging host, run `node scripts/check-staging.mjs https://your-staging-host.example`. This checks HTTPS redirects, successful pages/stylesheets, staging noindex, a fresh isolated IRT cart, a first public product's schema currency and bounded sitemap discovery/utility exclusions. It does not submit orders or change settings. See STAGING-CHECKS.md for skips and limits; amount conversion is checked more deeply by the fictional release suite and must be verified against real products. Authentication/firewall-protected staging requires the host's own approved access path; do not embed credentials in URLs or Git.

Before launch, verify actual shipping zones/prices/taxes, stock and media; Zarinpal's IRT/IRR mapping exactly once; sandbox paid/pending/failed/cancel/retry callbacks and duplicate callbacks; transactional email delivery; customer password-reset links; correct carrier tracking; cache bypass with two customer sessions; HTTPS; backups and a demonstrated restore; owner-reviewed shipping/returns/warranty/privacy/terms; and hosted mobile Core Web Vitals. Real agency labels, policies and contact details must come from the store owner. Brand identities remain a separate child-theme release.
