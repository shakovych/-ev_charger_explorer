class Network < ApplicationRecord
  has_many :stations, dependent: :destroy

  validates :name,
            presence: true,
            uniqueness: true

  validates :website,
            presence: true
end
