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

* Breakdown by agency and state:
````
SELECT t.name as name, pb.name as tag, COUNT(r.*) FROM info_requests as r, public_bodies as pb, has_tag_string_tags as t WHERE (r.created_at >= '2017-07-01' AND r.created_at < '2018-07-01') and r.public_body_id = pb.id and pb.id = t.model_id and t.name
in ('ACT','NSW','NT','QLD','SA','TAS','VIC','WA','federal') GROUP BY t.name, pb.name ORDER BY t.name, pb.name;
````
* everyone who's uploaded an election leaflet
* [code contributors to all projects](./scripts/contributor-count.sh)
* [PlanningAlerts contributors](./scripts/pa_contribs.sh)
* hackfest participants
* Members of Meetup group

Small potential additions:
* People who've posted to the morph.io forum
* People who have created issues on github / commented on them
