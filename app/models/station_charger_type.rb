class StationChargerType < ApplicationRecord
  belongs_to :station
  belongs_to :charger_type
end
