#!/bin/sh
set -e

# cloud_computing is excluded: CloudComputing::Engine appends its db/migrate
# path to the application, so installing its migrations would create duplicate
# pending migrations in db/migrate.
#
# Keep this list in sync with engines/ when adding a new engine.
ENGINES="announcements,api,authentication,comments,core,face,hardware,jobstat,octoface,pack,perf,reports,sessions,statistics,support,wiki,wikiplus"

bundle exec rake railties:install:migrations FROM="$ENGINES"
bundle exec rake db:migrate
