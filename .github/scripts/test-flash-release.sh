#!/usr/bin/env bash
set -euo pipefail

scripts=$(cd "$(dirname "$0")" && pwd)
sandbox=$(mktemp -d)
trap 'rm -r -- "${sandbox:?}"' EXIT
file=Formula/posrail-flash.rb
mkdir "$sandbox/Formula"
cp "$scripts/../../$file" "$sandbox/$file"
cd "$sandbox"
git init -q
git add "$file"
git -c user.name=Test -c user.email=test@example.invalid commit -qm base
base=$(git rev-parse HEAD)
branch=release/posrail-flash-v99.1.2

check() {
  bash "$scripts/check-flash-release.sh" "$base" "$1"
}

reject() {
  if check "$1" 2>/dev/null; then
    echo "Unexpectedly accepted $2" >&2
    exit 1
  fi
}

sed -E 's/^  version ".*"$/  version "99.1.2"/;s|/assets/([0-9]+)|/assets/9\1|;s/sha256 "./sha256 "0/' "$file" > candidate
cp candidate "$file"
check "$branch"
reject release/posrail-flash-v99.1.3 'a different version'
reject release/posrail-flash-v99x1x2 'an invalid version'
reject test 'a non-release branch'
sed 's|api.github.com|example.invalid|g' candidate > "$file"
reject "$branch" 'a different server'
sed 's|/assets/|/assets/foo|g' candidate > "$file"
reject "$branch" 'a malformed asset ID'
sed 's/sha256 "/sha256 "g/' candidate > "$file"
reject "$branch" 'a malformed checksum'
sed 's/^      sha256 .*/      sha256/' candidate > "$file"
reject "$branch" 'omitted checksums'
sed 's/^      url .*/      url/' candidate > "$file"
reject "$branch" 'omitted URLs'
sed 's/    bin.install /    puts /' candidate > "$file"
reject "$branch" 'a change to executable Ruby'
cp candidate "$file"
git add "$file"
touch Formula/other.rb
git add Formula/other.rb
reject "$branch" 'a mixed PR'
git restore --staged Formula/other.rb
mv "$file" original
ln -s ../candidate "$file"
reject "$branch" 'a symlink'
# Verify routing and credential lifetime without contacting GitHub.
mkdir bin tmp
export PATH="$sandbox/bin:$PATH" TMPDIR="$sandbox/tmp"
export HOMEBREW_GITHUB_API_TOKEN=public FLASH_RELEASES_READ_TOKEN=private
unset HOMEBREW_CURLRC
cat > bin/brew <<'STUB'
#!/usr/bin/env bash
set -euo pipefail
touch called
[[ -z ${FLASH_RELEASES_READ_TOKEN:-} ]]
[[ $* == "test-bot --only-formulae --testing-formulae=$TESTING_FORMULAE --added-formulae=$ADDED_FORMULAE --deleted-formulae=$DELETED_FORMULAE" ]]
if [[ $FLASH_RELEASE == true ]]; then
  [[ $HOMEBREW_GITHUB_API_TOKEN == private ]]
  grep -Fxq 'netrc-optional' "$HOMEBREW_CURLRC"
  grep -Fxq 'machine api.github.com login x-access-token password private' "${HOMEBREW_CURLRC%/*}/netrc"
else
  [[ $HOMEBREW_GITHUB_API_TOKEN == public && -z ${HOMEBREW_CURLRC:-} ]]
fi
exit "${BREW_RESULT:-0}"
STUB
chmod +x bin/brew

export FLASH_RELEASE=true TESTING_FORMULAE=pymodel/tap/posrail-flash ADDED_FORMULAE='' DELETED_FORMULAE=''
run="$scripts/test-formulae.sh"
if FLASH_RELEASES_READ_TOKEN='' bash "$run" 2>/dev/null; then exit 1; fi
if TESTING_FORMULAE='' bash "$run" 2>/dev/null; then exit 1; fi
if TESTING_FORMULAE="$TESTING_FORMULAE,other" bash "$run" 2>/dev/null; then exit 1; fi
if DELETED_FORMULAE=other bash "$run" 2>/dev/null; then exit 1; fi
[[ ! -e called ]]
bash "$run"
[[ -f called && -z $(ls -A tmp) ]]
result=0
BREW_RESULT=23 bash "$run" || result=$?
[[ $result == 23 && -z $(ls -A tmp) ]]
FLASH_RELEASE=false TESTING_FORMULAE=other ADDED_FORMULAE=other DELETED_FORMULAE=old bash "$run"
echo "Flash formula release checks passed"
