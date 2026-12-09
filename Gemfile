# frozen_string_literal: true

source "https://rubygems.org", cooldown: 4

source "https://gems.contribsys.com/" do
  gem "sidekiq-pro"
end

gem "acts-as-taggable-on", "~> 13.0"
gem "blacklight", "~> 7.43"
gem "blacklight-gallery", "~> 4.7"
gem "blacklight-oembed"
gem "blacklight-spotlight", github: "pulibrary/spotlight", branch: "main"
gem "bootstrap", "~> 4.6"
gem "bootstrap_form", "~> 4.0"
gem "carrierwave", "~> 2.2.1"
gem "dalli"
gem "devise", "~> 5.0.4"
gem "devise-guests", "~> 0.8"
gem "devise_invitable", "~> 2.0"
gem "faraday", ">= 1"
gem "faraday-follow_redirects"
gem "google-cloud-storage", group: :staging
gem "graphql-client"
gem "health-monitor-rails", "~> 12.9"
gem "honeybadger"
gem "iiif-presentation"
gem "iso-639"
gem "jbuilder", "~> 2.0"
gem "jquery-rails"
gem "multi_json"
gem "net-smtp", require: false
gem "nokogiri", "~> 1.19.1"
gem "omniauth", "> 1.0.0"
gem "omniauth-cas"
gem "omniauth-rails_csrf_protection"
# openseadragon is not compatible with sprockets starting at 1.0
gem "openseadragon", "< 1.0.0"
gem "open_uri_redirections"
gem "rack", "~> 3.2.6"
gem "rails", "~> 8.1.0"
gem "rails_semantic_logger"
gem "rbtree", ">= 0.4.6"
gem "redcarpet", "~> 3.6.0"
# Upgrading past redis 3.3.5 currently breaks deploy. Test any upgrades here carefully.
gem "redis", "~> 6.0"
gem "redis-namespace"
gem "riiif"
gem "rsolr", "~> 2.0"
# Required by blacklight-oembed
gem "kicks"
gem "rake", "~> 13.0"
gem "rubocop", "~> 1.92", require: false
gem "rubocop-capybara", require: false
gem "rubocop-rails", require: false
gem "rubocop-rspec", require: false
gem "ruby2_keywords"
gem "ruby-prof", require: false
gem "rubyzip", ">= 1.2.2"
gem "sassc-rails"
gem "sitemap_generator"
gem "sprockets", "~> 4.2"
gem "sprockets-es6"
gem "string_rtl"
gem "turbolinks"
gem "uglifier", "4.2.1"
gem "view_component", "3.24.0"
gem "vite_rails"
gem "vite_ruby"

group :development, :test do
  gem "bcrypt_pbkdf"
  gem "byebug"
  # see comment in spec/requests/pages_spec
  gem "cancancan"
  gem "capistrano-passenger"
  gem "capistrano-rails"
  gem "capistrano-rails-console"
  gem "capybara"
  gem "capybara-screenshot"
  gem "database_cleaner"
  gem "ed25519"
  gem "factory_bot_rails", require: false
  gem "pry-byebug"
  gem "pry-rails"
  gem "rails-controller-testing"
  gem "rspec-rails"
  gem "simplecov", require: false
  gem "sshkit", "~> 1.18"
  gem "webmock", require: false
end

group :test do
  gem "axe-core-rspec"
  gem "selenium-webdriver"
  gem "timecop"
end

group :development do
  gem "puma"
  gem "web-console", "~> 4.0"
end

group :production, :test do
  gem "pg"
end
