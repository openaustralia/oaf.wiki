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
                  curl -s https://api.github.com/orgs/planningalerts-scrapers/repos?access_token=b72b45bd92ab0cf39d88306f6f7376b0b9069678\&per_page=100\&page=${page} | jq '.[]|.html_url'
              done)
for repo in ${repo_urls[@]}; do
    repo=${repo//\"}
    repo=${repo#${repo_base}}
    git clone ${repo_base}${repo}.git
    pushd ${repo}
        git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ${CONTRIBFILE}
    popd
done
popd
cat ${CONTRIBFILE} | wc -l

