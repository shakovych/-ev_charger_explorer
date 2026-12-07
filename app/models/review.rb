class Review < ApplicationRecord
  belongs_to :station

  validates :title,
            presence: true

  validates :body,
            presence: true

  validates :rating,
            presence: true,
            inclusion: { in: 1..5 }
end
