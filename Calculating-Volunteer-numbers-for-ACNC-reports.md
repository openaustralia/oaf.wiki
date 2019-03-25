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
  #!/bin/sh
  git clone https://git'hub.com/openaustralia/morph.git
  git clone https://github.com/openaustralia/morph-cli.git
  git clone https://github.com/openaustralia/openaustralia-parser.git
  git clone https://github.com/openaustralia/twfy.git
  git clone https://github.com/openaustralia/publicwhip.git
  git clone https://github.com/openaustralia/righttoknow.git
  git clone https://github.com/openaustralia/planningalerts.git
  git clone https://github.com/openaustralia/australian_local_councillors_images.git
  git clone https://github.com/openaustralia/australian_local_councillors_popolo.git
  rm -f contributors.txt
  cd morph
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../morph-cli
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../openaustralia-parser
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../twfy
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../publicwhip
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../righttoknow
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../planningalerts
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../australian_local_councillors_images
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ../australian_local_councillors_popolo
  git log --format="%an" --after=2016-07-01 --before=2017-07-01 | sort -u >> ../contributors.txt
  cd ..
  cat contributors.txt | wc -l
  ```

* hackfest participants
* Members of Meetup group

Small potential additions:
* People who've posted to the morph.io forum
* People who have created issues on github / commented on them
* Contributors to planningalerts scrapers
  * Contributions to planningalerts scrapers
  * Time estimate - based on ~4 hours for a small fix
