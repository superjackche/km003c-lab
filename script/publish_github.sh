#!/usr/bin/env bash
# The tag and artifacts must already exist in the canonical Forgejo release.
set -euo pipefail
cd "$(dirname "$0")/.."

tag=${1:?usage: publish_github.sh TAG RELEASE_NOTES [OUTPUT_DIRECTORY]}
notes=${2:?usage: publish_github.sh TAG RELEASE_NOTES [OUTPUT_DIRECTORY]}
output=${3:-dist}
version=$(cat VERSION)
test "$tag" = "v$version"
test -f "$notes"

repo=superjackche/km003c-lab
archive="KM003C-Lab-${version}-macOS-arm64.zip"
(cd "$output" && shasum -a 256 -c "$archive.sha256")

revision=$(git rev-parse "$tag^{commit}")
canonical_main=$(git ls-remote --exit-code origin refs/heads/main | cut -f1)
canonical_tag=$(git ls-remote --exit-code origin "refs/tags/$tag" | cut -f1)
test "$revision" = "$canonical_main"
test "$(git rev-parse "refs/tags/$tag")" = "$canonical_tag"

git -c credential.helper= -c 'credential.helper=!gh auth git-credential' push --atomic \
    "https://github.com/$repo.git" "$revision:refs/heads/main" "refs/tags/$tag"
gh release create "$tag" --repo "$repo" --verify-tag --title "KM003C Lab $tag" --notes-file "$notes" \
    "$output/$archive" "$output/$archive.sha256"
