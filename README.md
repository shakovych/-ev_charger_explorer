# EV Charger Explorer

## Overview

EV Charger Explorer is a Ruby on Rails web application designed to browse and explore electric vehicle charging stations in Canada.

The application imports data from multiple sources and provides users with search, filtering, navigation, mapping and reporting functionality.

---

## Features

### Data Import

- CSV Station Import
- Faker Generated Reviews
- Seeded Network Data

### Navigation

- Home Page
- About Page
- Stations
- Networks
- Charger Types
- Amenities

### Search

- Keyword Search
- Province Filter
- Network Filter

### Pagination

Implemented using Kaminari.

### Mapping

OpenStreetMap integration.

### Associations

- One-to-Many
- Many-to-Many

---

## Models

Network

Station

Review

ChargerType

Amenity

StationChargerType

StationAmenity

---

## Technologies

Ruby on Rails

SQLite

Bootstrap 5

Kaminari

Faker

OpenStreetMap

---

## Running Locally

bundle install

rails db:create

rails db:migrate

rails db:seed

rails server

---

## Author

Ruslan Shakovych