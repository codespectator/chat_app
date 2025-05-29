# README

# Chat application

This is a simple chat application using ActionCable, Solid Queue and Tailwind.

## To get started

1. There is a docker compose file to get redis running, simply run `docker-compose up -d`

2. `bundle` to get the gems installed

3. `bin/rails db:setup` to setup the database

4. `bin/dev` will run all other required services

5. Visit localhost:3000

## Test suite

Tests are written in RSpec and can be exectuted as normal with `bundle exec rspec`
