#!/bin/sh

# update.sh

# updates github repository and saves the changes.
# 

cd "$(dirname "$0")" || exit 1

printf 'Commit name: '
read -r msg

if [ -z "$msg" ]; then
    echo "No name given, nothing pushed."
    exit 1
fi

if [ -e app/ui/woof/.git ]; then
    (
        cd app/ui/woof || exit 1
        git fetch -q origin || exit 1
        git symbolic-ref -q HEAD >/dev/null || git fetch -q . origin/main:main
        git switch -q main && git pull -q --rebase --autostash || exit 1
        [ -z "$(git diff --name-only --diff-filter=U)" ] || { echo "Conflict in woofUi, fix it first."; exit 1; }
        if [ -n "$(git status --porcelain)" ]; then
            git add -A && git commit -qm "$msg" || exit 1
        fi
        git push -q origin main
    ) || exit 1
fi

[ "$(basename "$PWD")" = "woof" ] || { echo "woofUi updated."; exit 0; }

git add . || exit 1
git commit -m "$msg"
git push
