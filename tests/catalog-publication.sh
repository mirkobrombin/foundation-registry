#!/usr/bin/env bash
set -euo pipefail

work=$(mktemp -d "$1/catalog-publication.XXXXXX")
remote=$work/remote.git
source=$work/source
git init -q --bare --initial-branch=main "$remote"
git init -q --initial-branch=main "$source"
git -C "$source" -c user.name=Fixture -c user.email=fixture@example.org \
    commit -q --allow-empty -m first
first=$(git -C "$source" rev-parse HEAD)
git -C "$source" -c user.name=Fixture -c user.email=fixture@example.org \
    commit -q --allow-empty -m second
second=$(git -C "$source" rev-parse HEAD)
git -C "$source" push -q "$remote" HEAD:refs/heads/main

mkdir "$work/first" "$work/second" "$work/late"
printf 'first\n' > "$work/first/catalog.json"
printf 'second\n' > "$work/second/catalog.json"
printf 'late\n' > "$work/late/catalog.json"

bash scripts/publish-catalog.sh "$work/first" "$remote" "$first"
test "$(git --git-dir="$remote" show catalog:index-revision)" = "$first"
bash scripts/publish-catalog.sh "$work/second" "$remote" "$second"
test "$(git --git-dir="$remote" show catalog:index-revision)" = "$second"
bash scripts/publish-catalog.sh "$work/late" "$remote" "$first"
test "$(git --git-dir="$remote" show catalog:catalog.json)" = second
