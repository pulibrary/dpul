# DPUL

[![Circle CI](https://circleci.com/gh/pulibrary/dpul.svg?style=svg)](https://circleci.com/gh/pulibrary/dpul)
[![Apache 2.0 License](https://img.shields.io/badge/license-Apache%202.0-blue.svg?style=plastic)](./LICENSE)
![Coverage Status](https://img.shields.io/badge/coverage-100%25-green.svg)

A [Spotlight](https://github.com/sul-dlss/spotlight) application for Princeton University Library,
formerly known as Pomegranate, but renamed to the offical brand: Digital PUL.

## Dependencies

* Ruby
* Nodejs
* Java (to run Solr server)
* Postgres
* Redis

## Initial Setup

```sh
git clone git@github.com:pulibrary/dpul.git
cd dpul
lpass login yournetid@princeton.edu
bin/setup_keys
bundle install
yarn install
mkdir public/uploads/spotlight
```

Remember you'll need to run `bundle install` and `yarn install` on an ongoing basis as dependencies are updated.

## Setup server

### Lando

Lando will automatically set up docker images for Solr and Postgres which match
the versions we use in Production. The ports will not collide with any other
projects you're using Solr/Postgres for, and you can easily clean up with `lando
destroy` or turn off all services with `lando poweroff`.

1. Install Lando DMG from <https://github.com/lando/lando/releases>
1. `rake servers:start`

### Running Tests

```sh
bundle exec rspec
```

If vite_ruby autoBuild isn't working, some of the js-dependent feature specs will fail. You can run `bin/vite dev --mode=test` to get them to pass.

## Running in Development

1. Run each of the services listed below in its own terminal as necessary.

    ```sh
    backend: bin/rails s
    frontend: bin/vite dev
    sidekiq: bundle exec sidekiq
    ```

1. Access DPUL at <http://localhost:3000/>

### Importing Development Data

1. Log in once via CAS
2. Run `rake dpul:site_admin`
3. Click "Create a New Collection"
4. Select a small collection and hit "Save"
  * To find a small collection: go to Figgy, submit a blank search, open the facet collection and click 'more', and page to the low-count collections
5. Either wait for a solr commit or manually commit in the rails console with
   `Blacklight.default_index.connection.commit`

### Auto-update from [Figgy](https://github.com/pulibrary/figgy)

Figgy announces events to a durable RabbitMQ fanout exchange. In order to use them, do the
following:

1. Configure the `events` settings in `config/config.yml`
2. Run `WORKERS=FiggyEventHandler rake sneakers:run`

This will subscribe to the events and update the DPUL records when they're
created, updated, or deleted.

## Deploying with Devbox

[Devbox](https://www.jetify.com/devbox) provides the Ruby version needed to
install gems and run Capistrano, with no asdf required.

`sidekiq-pro` is installed from a private gem server. Devbox includes the
LastPass CLI, and `devbox run setup` runs `bin/setup_keys` to fetch the
Sidekiq Pro credentials from LastPass. Log in to LastPass first:

```text
devbox run lpass login <your-email>
devbox run setup              # fetch keys, then bundle install (gems go in ./.gem)
devbox run deploy-staging     # bundle exec cap staging deploy
devbox run deploy-production  # bundle exec cap production deploy
```

To deploy a branch, run `BRANCH=<branch> devbox run deploy-staging`. Use
`devbox shell` for an interactive shell with the same environment.

## Reindexing production or staging

To ensure production or staging indexes are up to date:

1. ssh as the deploy user
1. `cd /opt/dpul/current`
1. `bundle exec rake dpul:reindex:collections`

Note that this enqueues indexing for each collection, and actual indexing is run
via background jobs. On DPUL, indexing a collection also deletes records that
have been removed from the collection.

## Replicate database and solr index from production to staging

* Note it will default to today's backups unless you supply an env var like `DATE=2021-10-21`

```text
ssh pulsys@dpul-staging1 'sudo service nginx stop' && bundle exec cap staging replicate:to_staging && ssh pulsys@dpul-staging1 'sudo service nginx start'
```
