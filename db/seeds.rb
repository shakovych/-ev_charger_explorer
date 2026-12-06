# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "csv"
require "faker"

puts "Cleaning database..."

Review.destroy_all
StationAmenity.destroy_all
StationChargerType.destroy_all

Station.destroy_all

Network.destroy_all
Amenity.destroy_all
ChargerType.destroy_all

puts "Database cleaned"

# ---------------------
# NETWORKS
# ---------------------

puts "Creating networks..."

network_names = [
  "Tesla",
  "ChargePoint",
  "FLO",
  "Electrify Canada",
  "Shell Recharge",
  "EV Connect",
  "Blink Charging"
]

network_names.each do |network_name|
  Network.create!(
    name: network_name,
    website: "https://#{network_name.parameterize}.com"
  )
end

puts "#{Network.count} networks created"

# ---------------------
# CHARGER TYPES
# ---------------------

puts "Creating charger types..."

charger_types = [
  ["Level 1", "Slow"],
  ["Level 2", "Medium"],
  ["DC Fast", "Fast"],
  ["Tesla Supercharger", "Very Fast"]
]

charger_types.each do |name, level|
  ChargerType.create!(
    name: name,
    level: level
  )
end

puts "#{ChargerType.count} charger types created"

# ---------------------
# AMENITIES
# ---------------------

puts "Creating amenities..."

[
  "Restaurant",
  "Coffee Shop",
  "WiFi",
  "Washroom",
  "Shopping Mall",
  "Hotel"
].each do |amenity_name|
  Amenity.create!(name: amenity_name)
end

puts "#{Amenity.count} amenities created"

# ---------------------
# CSV IMPORT
# ---------------------

puts "Importing stations..."

csv_path = Rails.root.join(
  "db",
  "data",
  "stations.csv"
)

CSV.foreach(
  csv_path,
  headers: true
) do |row|

  network =
    Network.find_by(
      name: row["network"]
    )

  station = Station.create!(
    name: row["name"],
    address: row["address"],
    city: row["city"],
    province: row["province"],
    latitude: row["latitude"],
    longitude: row["longitude"],
    network: network
  )

  ChargerType.order("RANDOM()")
             .limit(rand(1..3))
             .each do |charger_type|

    StationChargerType.create!(
      station: station,
      charger_type: charger_type
    )
  end

  Amenity.order("RANDOM()")
         .limit(rand(2..4))
         .each do |amenity|

    StationAmenity.create!(
      station: station,
      amenity: amenity
    )
  end
end

puts "#{Station.count} stations created"

# ---------------------
# FAKER REVIEWS
# ---------------------

puts "Creating reviews..."

Station.find_each do |station|

  rand(3..8).times do

    Review.create!(
      station: station,
      title: Faker::Lorem.sentence(word_count: 3),
      body: Faker::Lorem.paragraph,
      rating: rand(1..5)
    )

  end
end

puts "#{Review.count} reviews created"

puts "Done!"