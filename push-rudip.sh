#!/bin/bash
here_hash=$(git rev-parse --short HEAD)

git fetch rudip irisa:irisa
git checkout irisa
git merge --squash --allow-unrelated-histories release
git checkout --theirs .
git add -A
git commit -m 'Update irisa branch with latest state of release branch'
git tag "irisa-$here_hash"

there_hash=$(git rev-parse --short HEAD)
# git pull rudip merge-request-branch
git push rudip head:irisa tags "$here_hash"
# git push rudip --delete merge-request-branch
git checkout release
git tag "rudip-$there_hash"
