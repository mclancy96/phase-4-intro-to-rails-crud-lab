# Rails CRUD Lab

Welcome to the Rails CRUD Practice Lab! This is a Rails 8.0.2.1 app using Ruby 3.4.5.

## Setup Instructions

1. **Install dependencies:**
	```sh
	bundle install
	```
2. **Run the server:**
	```sh
	bin/rails server
	```
	Visit [http://localhost:3000](http://localhost:3000) in your browser.
3. **Run the test suite:**
	```sh
	bundle exec rspec
	```

## Your Task

- Scaffold or manually build an `ArticlesController` with CRUD actions.
- Implement full CRUD for `Article` (create, list, show, edit, delete).
- Views should allow creating, listing, showing, editing, and deleting articles.

## Example Steps

1. Scaffold the resource:
	```sh
	bin/rails generate scaffold Article title:string body:text
	bin/rails db:migrate
	```
	(Or manually create the controller, model, views, and routes.)

## RSpec Test

Tests are provided to check creating, showing, editing, and deleting articles.

---

Happy coding!
# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
