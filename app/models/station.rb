class Station < ApplicationRecord
  belongs_to :network

  has_many :reviews, dependent: :destroy

  has_many :station_charger_types,
           dependent: :destroy

  has_many :charger_types,
           through: :station_charger_types

  has_many :station_amenities,
           dependent: :destroy

  has_many :amenities,
           through: :station_amenities

  validates :name,
            presence: true

  validates :address,
            presence: true

  validates :city,
            presence: true

  validates :province,
            presence: true
end
