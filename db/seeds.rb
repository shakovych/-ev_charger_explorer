require "csv"
require "faker"

puts "==================================="
puts "EV Charger Explorer Seed Process"
puts "==================================="

# ------------------------------------
# CLEAN DATABASE
# ------------------------------------

puts "Cleaning database..."

Review.destroy_all
StationAmenity.destroy_all
StationChargerType.destroy_all

Station.destroy_all

Network.destroy_all
Amenity.destroy_all
ChargerType.destroy_all

puts "Database cleaned."

# ------------------------------------
# NETWORKS
# DATA SOURCE #1
# ------------------------------------

puts "Creating Networks..."

networks = [
  ["Tesla", "https://tesla.com"],
  ["ChargePoint", "https://chargepoint.com"],
  ["FLO", "https://flo.com"],
  ["Electrify Canada", "https://electrify-canada.ca"],
  ["Shell Recharge", "https://shellrecharge.com"],
  ["Blink Charging", "https://blinkcharging.com"],
  ["EV Connect", "https://evconnect.com"]
]

networks.each do |name, website|
  Network.create!(
    name: name,
    website: website
  )
end

puts "#{Network.count} networks created."

# ------------------------------------
# CHARGER TYPES
# ------------------------------------

puts "Creating Charger Types..."

[
  ["Level 1", "Slow"],
  ["Level 2", "Medium"],
  ["DC Fast", "Fast"],
  ["Tesla Supercharger", "Very Fast"]
].each do |name, level|

  ChargerType.create!(
    name: name,
    level: level
  )

end

puts "#{ChargerType.count} charger types created."

# ------------------------------------
# AMENITIES
# ------------------------------------

puts "Creating Amenities..."

[
  "Coffee Shop",
  "Restaurant",
  "Hotel",
  "Shopping Mall",
  "WiFi",
  "Washroom",
  "Park",
  "Gas Station"
].each do |name|

  Amenity.create!(name: name)

end

puts "#{Amenity.count} amenities created."

# ------------------------------------
# BASE CSV IMPORT
# DATA SOURCE #2
# ------------------------------------

puts "Importing CSV Stations..."

csv_path = Rails.root.join(
  "db",
  "data",
  "stations.csv"
)

base_stations = []

CSV.foreach(csv_path, headers: true) do |row|

  base_stations << row.to_h

end

puts "#{base_stations.count} base stations loaded."

# ------------------------------------
# GENERATE MANY STATIONS
# ------------------------------------

puts "Creating Stations..."

150.times do

  source = base_stations.sample

  network =
    Network.find_by(
      name: source["network"]
    )

  station = Station.create!(

    name:
      "#{source["name"]} #{Faker::Alphanumeric.alpha(number: 4).upcase}",

    address:
      Faker::Address.street_address,

    city:
      source["city"],

    province:
      source["province"],

    latitude:
      source["latitude"].to_f +
      rand(-0.05..0.05),

    longitude:
      source["longitude"].to_f +
      rand(-0.05..0.05),

    network:
      network
  )

  ChargerType
    .order("RANDOM()")
    .limit(rand(1..3))
    .each do |charger_type|

    StationChargerType.create!(
      station: station,
      charger_type: charger_type
    )

  end

  Amenity
    .order("RANDOM()")
    .limit(rand(2..5))
    .each do |amenity|

    StationAmenity.create!(
      station: station,
      amenity: amenity
    )

  end
end

puts "#{Station.count} stations created."

# ------------------------------------
# REVIEWS
# DATA SOURCE #3 (FAKER)
# ------------------------------------

puts "Creating Reviews..."

Station.find_each do |station|

  rand(3..8).times do

    Review.create!(

      station: station,

      title:
        Faker::Lorem.sentence(word_count: 4),

      body:
        Faker::Lorem.paragraph(
          sentence_count: 4
        ),

      rating:
        rand(1..5)
    )

  end

end

puts "#{Review.count} reviews created."

# ------------------------------------
# FINAL TOTALS
# ------------------------------------

puts ""
puts "==================================="
puts "DATABASE SUMMARY"
puts "==================================="

puts "Networks: #{Network.count}"
puts "Stations: #{Station.count}"
puts "Charger Types: #{ChargerType.count}"
puts "Amenities: #{Amenity.count}"
puts "Reviews: #{Review.count}"

total_records =
  Network.count +
  Station.count +
  ChargerType.count +
  Amenity.count +
  Review.count

puts ""
puts "TOTAL RECORDS: #{total_records}"

puts "==================================="
puts "SEED COMPLETE"
puts "==================================="