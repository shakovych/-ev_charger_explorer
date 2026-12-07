# EV Charger Explorer
## Intro to Rails Final Project Submission

**Student:** Ruslan Shakovych
**Course:** Intro to Rails
**Instructor:** Mr. Arthur

---

# Project Overview

EV Charger Explorer is a Ruby on Rails web application that allows users to browse, search, filter, and visualize electric vehicle charging stations.

The application was developed using Ruby on Rails, SQLite, Bootstrap, Kaminari, Faker, and OpenStreetMap. The project demonstrates database design, data importing, model associations, search functionality, hierarchical data navigation, pagination, mapping, and responsive web design.

---

# Application Features

## Data Management

- Multiple ActiveRecord models
- Model validations
- One-to-many associations
- Many-to-many associations
- CSV data importing
- Faker-generated review data
- Seeded lookup data

## User Navigation

- Home page
- About page
- Stations listing
- Networks listing
- Charger Types listing
- Amenities listing

## Data Navigation

- Collection pages
- Member detail pages
- Hierarchical navigation between related records
- Multi-model data display

## Search and Filtering

- Keyword station search
- Province filtering
- Network filtering
- Combined hierarchical search

## Interface Features

- Bootstrap responsive design
- Pagination using Kaminari
- OpenStreetMap integration
- ERB conditional rendering

---

# Data Sources

### Source 1: CSV Dataset

Charging station information including:

- Station Name
- Address
- City
- Province
- Latitude
- Longitude
- Network

### Source 2: Faker

Generated review data including:

- Review Title
- Review Body
- Rating

### Source 3: Application Seed Data

Generated:

- Networks
- Charger Types
- Amenities

---

# Database Models

- Network
- Station
- Review
- ChargerType
- Amenity
- StationChargerType
- StationAmenity

---

# Deployment Information

## Live Application

https://ev-charger-explorer.onrender.com

## GitHub Repository

https://github.com/shakovych/-ev_charger_explorer

---

# Technologies Used

- Ruby on Rails
- SQLite
- Bootstrap 4
- Kaminari
- Faker
- OpenStreetMap
- Git
- GitHub
- Render

---

# Project Outcomes

This project successfully demonstrates:

- Database design and implementation
- Data import and management
- ActiveRecord associations
- Search and filtering capabilities
- Hierarchical data navigation
- Mapping integration
- Responsive user interface design
- Source control and deployment

Thank you for reviewing my project.