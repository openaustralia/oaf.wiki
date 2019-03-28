_Originally based on [262](https://github.com/openaustralia/oaf/issues/262)_

We want to count:

* everyone who's put in a request at righttoknow
  ```sh
  deploy@righttoknow.org.au:/srv/www/production/current$ bundle exec rails c production
  2.0.0-p353 :002 > InfoRequest.where("created_at >= ? AND created_at < ?", "2017-07-01", "2018-07-01").collect { |i| i.user }.uniq.count
   => 622
  irb(main):002:0> InfoRequest.where("created_at >= ? AND created_at < ?", "2017-07-01", "2018-07-01").count
   (1.3ms)  SELECT COUNT(*) FROM "info_requests" WHERE (created_at >= '2017-07-01' AND created_at < '2018-07-01')
  => 977
  irb(main):003:0> InfoRequest.where("created_at >= ? AND created_at < ?", "2016-07-01", "2017-07-01").count
   (3.2ms)  SELECT COUNT(*) FROM "info_requests" WHERE (created_at >= '2016-07-01' AND created_at < '2017-07-01')
  => 1668

  ```
* everyone who's uploaded an election leaflet
* code contributors to all projects
  ```sh
  #!/bin/bash
  set -euo pipefail
  IFS=$'\n\t'

  CONTRIBFILE=${PWD}/contributors.txt
  REPOS=("morph"
         "morph-cli"
         "openaustralia-parser"
         "twfy"
         "publicwhip"
         "righttoknow"
         "planningalerts"
         "australian_local_councillors_images"
         "australian_local_councillors_popolo"
        )
  rm -f ${CONTRIBFILE}
  for repo in ${REPOS[@]}; do
      git clone https://github.com/openaustralia/${repo}.git
      pushd ${repo}
      git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ${CONTRIBFILE}
      popd
  done
  cat ${CONTRIBFILE} | wc -l
  ```
* PlanningAlerts contributors
  ```sh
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
  ```

* hackfest participants
* Members of Meetup group

Small potential additions:
* People who've posted to the morph.io forum
* People who have created issues on github / commented on them
