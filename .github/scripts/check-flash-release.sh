#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C

base=${1:?missing base commit}
branch=${2:?missing release branch}
formula=Formula/posrail-flash.rb

fail() {
  echo "Flash release rejected: $1" >&2
  exit 1
}

[[ $branch =~ ^release/posrail-flash-v([0-9]+\.[0-9]+\.[0-9]+)$ ]] || fail "invalid branch"
version=${BASH_REMATCH[1]}
[[ -f $formula && ! -L $formula && ! -x $formula ]] || fail "expected a regular formula"
[[ $(git diff --no-renames --name-only "$base" --) == "$formula" ]] || fail "expected only $formula"
grep -Fxq "  version \"$version\"" "$formula" || fail "version does not match the branch"

# Only the version, numeric asset IDs and checksums may differ from trusted Ruby.
template() {
  awk '
    /^  version "[0-9]+\.[0-9]+\.[0-9]+"$/ { versions++; $0 = "version" }
    /^      url "https:\/\/api\.github\.com\/repos\/PyModel\/flash-releases\/releases\/assets\/[1-9][0-9]*",$/ {
      urls++
      $0 = "url"
    }
    /^      sha256 "[0-9a-f]{64}"$/ { digests++; $0 = "sha256" }
    { print }
    END { if (versions != 1 || urls != 4 || digests != 4) exit 1 }
  ' | git hash-object --stdin
}

expected=$(git show "$base:$formula" | template) || fail "invalid base formula"
actual=$(template < "$formula") || fail "expected one version and four asset and checksum pairs"
[[ $actual == "$expected" ]] || fail "unexpected changes to the generated formula"
