#!/usr/bin/env bash
set -euo pipefail

catalog=$1
remote=$2
revision=$3
cd "$catalog"

git init --quiet --initial-branch=catalog
git remote add origin "$remote"
git fetch --quiet origin refs/heads/main:refs/remotes/origin/main
if ! git merge-base --is-ancestor "$revision" refs/remotes/origin/main; then
    echo "Catalog revision is outside the main branch"
    exit 1
fi
printf '%s\n' "$revision" > index-revision

for attempt in 1 2 3 4 5; do
    previous=$(git ls-remote origin refs/heads/catalog | cut -f 1)
    if [ -n "$previous" ]; then
        git fetch --quiet --depth=1 origin refs/heads/catalog
        tracked=$(git rev-parse FETCH_HEAD)
        if published=$(git show "$tracked:index-revision" 2>/dev/null); then
            if ! git merge-base --is-ancestor "$published" "$revision"; then
                echo "A newer index revision is already published"
                exit 0
            fi
        fi
        git reset --quiet --mixed "$tracked"
    fi
    git add --all
    if git diff --cached --quiet; then
        echo "Catalog files are current"
        exit 0
    fi
    git -c user.name=github-actions \
        -c user.email=41898282+github-actions[bot]@users.noreply.github.com \
        commit --quiet -m "chore: generate package catalog"
    if git push origin HEAD:refs/heads/catalog; then
        exit 0
    fi
    echo "Catalog push failed on attempt $attempt"
done
exit 1
