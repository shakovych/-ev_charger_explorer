class Amenity < ApplicationRecord
  has_many :station_amenities,
           dependent: :destroy

  has_many :stations,
           through: :station_amenities

  validates :name,
            presence: true,
            uniqueness: true
end
