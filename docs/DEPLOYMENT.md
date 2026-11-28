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

GitHub is the source repository. A manual deployment workflow is available for the shared theme and plugin. Each store needs its own hosting configuration before the workflow can connect. The local demo is separate from hosted staging.

## Deploy shared WordPress code from GitHub

The **Deploy shared WordPress code** workflow is available under Actions on `main`. It uses the host's SSH access and reads files from a committed revision of this repository. It syncs only `wp-content/themes/wp-main-theme` and `wp-content/plugins/wp-store-catalog`. Install both packages on the target first. Child themes still deploy from their respective store repositories.

1. Create the GitHub environment that matches the workflow target, such as `tattoomato-staging`. Restrict deployments to `main` and set production reviewers where available. Use a separate hosting deploy account and key for each target, with writes limited to the two managed directories. The SSH host needs `rsync`, `realpath`, and those directories at their actual paths without symbolic links.
2. Set environment variables `DEPLOY_HOST`, `DEPLOY_USER`, `WP_ROOT` and optionally `DEPLOY_PORT` (defaults to 22). `WP_ROOT` is the absolute WordPress installation directory. Add environment secrets `DEPLOY_KEY` (the SSH private key) and `DEPLOY_KNOWN_HOSTS` (the host entry verified with the provider, including `[host]:port` for a non-default port). Keep these secrets per environment.
3. Dispatch the workflow with **Apply changes** unchecked to preview the file changes. Leave **Remove files absent from the release** unchecked to retain extra files. Check it when an intentional deletion or rollback requires an exact code sync. Keep store customization outside the two managed directories.
4. After checking the plan and taking a backup, dispatch the same full release SHA with **Apply changes** checked. Both directories are checked before transfers. File replacements are delayed until each directory's transfer is complete. The two directories update separately, so rerun or roll back both if a transfer fails. Run the staging preflight and check the store before deploying the same SHA to production.
5. For rollback, dispatch the last known good SHA from `main` with removal enabled so files added by the newer release are removed. A code rollback does not reverse database migrations. Keep the host backup for recovery.

To trigger the workflow from an API client, use GitHub's [workflow dispatch endpoint](https://docs.github.com/en/rest/actions/workflows#create-a-workflow-dispatch-event) with `ref` set to `main` and the same `target`, `release`, `apply`, and `prune` inputs. A fine-grained token needs Actions write access to this repository. The hosting key stays in its GitHub environment.

## Read-only staging preflight

After deploying to a real staging host, run `node scripts/check-staging.mjs https://your-staging-host.example`. This checks HTTPS redirects, successful pages/stylesheets, staging noindex, a fresh isolated IRT cart, a first public product's schema currency and bounded sitemap discovery/utility exclusions. It does not submit orders or change settings. See STAGING-CHECKS.md for skips and limits; amount conversion is checked more deeply by the fictional release suite and must be verified against real products. Authentication/firewall-protected staging requires the host's own approved access path; do not embed credentials in URLs or Git.

Before launch, verify actual shipping zones/prices/taxes, stock and media; Zarinpal's IRT/IRR mapping exactly once; sandbox paid/pending/failed/cancel/retry callbacks and duplicate callbacks; transactional email delivery; customer password-reset links; correct carrier tracking; cache bypass with two customer sessions; HTTPS; backups and a demonstrated restore; owner-reviewed shipping/returns/warranty/privacy/terms; and hosted mobile Core Web Vitals. Real agency labels, policies and contact details must come from the store owner. Brand identities remain a separate child-theme release.
