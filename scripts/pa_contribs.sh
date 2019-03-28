#!/usr/bin/env bash
#http://redsymbol.net/articles/unofficial-bash-strict-mode/
set -euo pipefail
IFS=$'\n\t'

CONTRIBFILE=${PWD}/pa_contributors.txt
PA_REPO_DIR=${PWD}/pa/
mkdir -p ${PA_REPO_DIR}
pushd ${PA_REPO_DIR}
## Planningalerts repos

repo_base="https://github.com/planningalerts-scrapers/"
repo_urls=$(for page in 1 2 3; do
                curl -s https://api.github.com/orgs/planningalerts-scrapers/repos?per_page=100\&page=${page} | jq -r '.[] | .name'
              done)
for repo in ${repo_urls[@]}; do
    git clone ${repo_base}${repo}.git
    pushd ${repo}
        git log --format="%an" --after=2016-07-01 --before=2017-07-01 >> ${CONTRIBFILE}
    popd
done
popd
cat ${CONTRIBFILE} | wc -l

