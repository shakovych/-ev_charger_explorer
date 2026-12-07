class ChargerType < ApplicationRecord
  has_many :station_charger_types,
           dependent: :destroy

  has_many :stations,
           through: :station_charger_types

  validates :name,
            presence: true,
            uniqueness: true

  validates :level,
            presence: true
end
