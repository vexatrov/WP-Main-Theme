#!/usr/bin/env bash
set -euo pipefail
umask 077

fail() { printf 'Deployment stopped: %s\n' "$1" >&2; exit 1; }

[[ ${RELEASE_SHA:-} =~ ^[0-9a-f]{40}$ ]] || fail 'Use a full commit SHA.'
[[ $(git cat-file -t "$RELEASE_SHA") == commit ]] || fail 'Release must identify a commit.'
git merge-base --is-ancestor "$RELEASE_SHA" HEAD || fail 'Release must be in the checked-out main history.'
[[ ${DEPLOY_HOST:-} =~ ^[a-zA-Z0-9][a-zA-Z0-9.-]*$ ]] || fail 'Set DEPLOY_HOST to a hostname or IPv4 address.'
[[ ${DEPLOY_USER:-} =~ ^[a-zA-Z_][a-zA-Z0-9_-]*$ ]] || fail 'Set a valid DEPLOY_USER.'
port=${DEPLOY_PORT:-22}
[[ $port =~ ^[1-9][0-9]{0,4}$ ]] && (( port <= 65535 )) || fail 'Set a valid DEPLOY_PORT.'
[[ ${WP_ROOT:-} =~ ^(/[a-zA-Z0-9_][a-zA-Z0-9_.-]*)+$ ]] || fail 'Set WP_ROOT to the absolute WordPress directory without a trailing slash.'
[[ -n ${DEPLOY_KEY:-} && -n ${DEPLOY_KNOWN_HOSTS:-} ]] || fail 'Set the environment SSH key and verified known_hosts entry.'
[[ ${APPLY:-false} =~ ^(true|false)$ && ${PRUNE:-false} =~ ^(true|false)$ ]] || fail 'Apply and prune must be booleans.'

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
theme=themes/wp-main-theme
plugin=plugins/wp-store-catalog
git archive "$RELEASE_SHA" "$theme" "$plugin" | tar -x -C "$work"
[[ -f $work/$theme/style.css && -f $work/$plugin/wp-store-catalog.php ]] || fail 'Release is missing a managed component.'
[[ -z $(find "$work" -type l -print -quit) ]] || fail 'Release contains a symbolic link.'
find "$work" -type f -name '*.php' -print0 | xargs -0 -r -n 1 php -l >/dev/null

printf '%s\n' "$DEPLOY_KEY" > "$work/key"
printf '%s\n' "$DEPLOY_KNOWN_HOSTS" > "$work/known_hosts"
unset DEPLOY_KEY DEPLOY_KNOWN_HOSTS
ssh_options=(-F /dev/null -p "$port" -i "$work/key" -o BatchMode=yes -o IdentitiesOnly=yes
  -o StrictHostKeyChecking=yes -o GlobalKnownHostsFile=/dev/null -o "UserKnownHostsFile=$work/known_hosts" -o ConnectTimeout=15)
remote="$DEPLOY_USER@$DEPLOY_HOST"
content="$WP_ROOT/wp-content"
theme_target="$content/themes/wp-main-theme"
plugin_target="$content/plugins/wp-store-catalog"

# All interpolated paths have passed the strict WP_ROOT check above.
ssh "${ssh_options[@]}" "$remote" "test -f '$WP_ROOT/wp-load.php' &&
  test \"\$(realpath '$theme_target')\" = '$theme_target' &&
  test \"\$(realpath '$plugin_target')\" = '$plugin_target' &&
  test -f '$theme_target/style.css' && test -f '$plugin_target/wp-store-catalog.php'" \
  || fail 'Both managed components must already be installed under the configured WordPress directory.'

options=(-rt --checksum --itemize-changes --delay-updates)
if [[ ${PRUNE:-false} == true ]]; then options+=(--delete-delay); fi
printf -v transport '%q ' ssh "${ssh_options[@]}"
echo "Planning WordPress release $RELEASE_SHA"
rsync "${options[@]}" --dry-run -e "$transport" -- "$work/$theme/" "$remote:$theme_target/"
rsync "${options[@]}" --dry-run -e "$transport" -- "$work/$plugin/" "$remote:$plugin_target/"
if [[ ${APPLY:-false} != true ]]; then exit 0; fi

rsync "${options[@]}" -e "$transport" -- "$work/$theme/" "$remote:$theme_target/"
rsync "${options[@]}" -e "$transport" -- "$work/$plugin/" "$remote:$plugin_target/"
echo "Deployed shared WordPress release $RELEASE_SHA"
