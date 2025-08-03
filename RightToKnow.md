# Right To Know (dot org dot au)

https://www.righttoknow.org.au

## What
Right to know is an install of Alaveteli, with a theme added to make it Australian

## Where
Hosted on AWS. TODO: IPs etc.

## How to do things

### Deployment

Servers (production,staging etc) are created with Terraform (you probably don't need to make more server normally)

Code is deployed to Capistrano (TODO add link/info)

Config is altered using ansible (TODO add link/info)


### Useful logs on Right to Know 

```
-rw-rw-r-- 1 deploy deploy         0 Aug  2 06:25 /srv/www/production/shared/log/foi-alert-tracks.log
-rw-rw-r-- 1 deploy deploy         0 Aug  2 06:25 /srv/www/production/shared/log/foi-purge-varnish.log
-rw-rw-r-- 1 deploy deploy         0 Aug  2 06:25 /srv/www/production/shared/log/newrelic_agent.log
-rw-r--r-- 1 deploy deploy 638766882 Aug  4 07:28 /srv/www/production/shared/log/production.log
-rw-rw-r-- 1 deploy deploy         0 Aug  2 06:25 /srv/www/production/shared/log/reindex_public_bodies.log
-rw-r--r-- 1 deploy deploy         0 Aug  2 06:25 /srv/www/production/shared/log/send-notifications.log
-rw-rw-r-- 1 deploy deploy     82880 Aug  4 05:05 /srv/www/production/shared/log/update-xapian-index.log
```

### 
To restart the rails process:

```
sudo su - deploy
cd /srv/www/production/current
bundle exec rails restart
```

### Common Problems

More words here

### Set Up Development

more words here