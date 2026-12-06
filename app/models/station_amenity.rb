class StationAmenity < ApplicationRecord
  belongs_to :station
  belongs_to :amenity
end
