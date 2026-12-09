#!/bin/bash -exu
BASE_DIR="$(mktemp -d)"
# Requires Hugo >= 0.123.7 (set HUGO=/path/to/hugo to use a specific binary).
HUGO="${HUGO:-hugo}"
"${HUGO}" version
"${HUGO}" --cleanDestinationDir
mv "public/" "${BASE_DIR}/"
cp CNAME "${BASE_DIR}/"
git checkout master

if [[ -d .git ]]; then
  rm -rfv *
  mv ${BASE_DIR}/public/* .
  mv "${BASE_DIR}/CNAME"  .
  git add -A && git commit -m "New version" && git push -f
fi

git checkout develop
