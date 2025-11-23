# POSApp (Rails + jQuery + Bootstrap)

## Overview

Simple point-of-sale (POS) app for a single retail store with customer sign-up, cart, barcode scanning, checkout (AJAX), discounts, returns, and admin sales dashboard with CSV export.

## Tech stack

- Ruby on Rails 7.x
- PostgreSQL
- Devise (customers)
- jQuery + Bootstrap (front-end)
- RSpec + Capybara (tests)

## Setup

1. Install Ruby & Postgres.
2. Clone repo.
3. `bundle install`
4. `rails db:create db:migrate db:seed`
5. `bin/rails server`
6. Visit `http://localhost:3000`

Admin user seeded: `alice@example.com` / `password`

## Key endpoints

- `GET /` products listing
- `POST /cart/scan` add by barcode (AJAX)
- `POST /cart/apply_discount` apply promo
- `POST /orders` create order (AJAX payment)
- Admin: `GET /admin/dashboard`, `GET /admin/sales_export?date=YYYY-MM-DD`

## Tests

Run `bundle exec rspec`.
