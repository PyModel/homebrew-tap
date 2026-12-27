#!/usr/bin/env bash
set +x
set -euo pipefail

if [[ ${FLASH_RELEASE:-} == true ]]; then
  if [[ $TESTING_FORMULAE != pymodel/tap/posrail-flash || -n $ADDED_FORMULAE || -n $DELETED_FORMULAE ]]; then
    echo "Expected exactly the updated pymodel/tap/posrail-flash formula." >&2
    exit 1
  fi
  if [[ ! ${FLASH_RELEASES_READ_TOKEN:-} =~ ^[a-zA-Z0-9_.-]+$ ]]; then
    echo "Set FLASH_RELEASES_READ_TOKEN in the protected flash-releases environment." >&2
    exit 1
  fi

  # The formula uses Homebrew's token. The online audit probes the URL separately with curl.
  original_umask=$(umask)
  umask 077
  auth=$(mktemp -d)
  trap 'rm -r -- "${auth:?}"' EXIT
  printf 'machine api.github.com login x-access-token password %s\n' "$FLASH_RELEASES_READ_TOKEN" > "$auth/netrc"
  printf 'netrc-optional\nnetrc-file = "%s/netrc"\n' "$auth" > "$auth/curlrc"
  umask "$original_umask"
  export HOMEBREW_CURLRC="$auth/curlrc"
  export HOMEBREW_GITHUB_API_TOKEN="$FLASH_RELEASES_READ_TOKEN"
fi
unset FLASH_RELEASES_READ_TOKEN

brew test-bot --only-formulae \
  --testing-formulae="$TESTING_FORMULAE" \
  --added-formulae="$ADDED_FORMULAE" \
  --deleted-formulae="$DELETED_FORMULAE"
