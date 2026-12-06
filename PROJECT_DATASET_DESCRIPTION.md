# EV Charger Explorer Dataset Description

## Project Overview

EV Charger Explorer is a Ruby on Rails application that allows users to browse, search, filter, and visualize EV charging stations across Canada.

The project integrates multiple data sources and stores the imported data in a relational SQLite database.

---

## Data Source 1 - CSV Dataset

The application imports charging station information from a CSV file.

Fields imported:

- Station Name
- Address
- City
- Province
- Latitude
- Longitude
- Network

This dataset populates the Station model.

---

## Data Source 2 - Faker Generated Data

The Faker gem is used to generate realistic review data.

Fields generated:

- Review Title
- Review Body
- Review Rating

This data populates the Review model.

---

## Data Source 3 - Application Seeded Data

The following records are generated during seeding:

- Networks
- Amenities
- Charger Types

These provide lookup tables and relationships for imported charging stations.

---

## Database Relationships

Network
has_many Stations

Station
belongs_to Network

Station
has_many Reviews

Station
has_many Charger Types

Station
has_many Amenities

Review
belongs_to Station

---

## Project Scale

Generated Records:

- 200+ Stations
- 800+ Reviews
- Multiple Networks
- Multiple Charger Types
- Multiple Amenities

Total database records exceed project requirements.