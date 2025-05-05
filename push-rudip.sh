#!/bin/bash
git fetch rudip irisa:irisa
git checkout irisa
git merge --squash --allow-unrelated-histories release
git checkout --theirs .
git add -A
git commit -m 'Update irisa branch with latest state of release branch'
hash=$(git rev-parse --short HEAD)
# git pull rudip merge-request-branch
git push rudip head:irisa
# git push rudip --delete merge-request-branch
git checkout release
git tag "rudip-$hash"
