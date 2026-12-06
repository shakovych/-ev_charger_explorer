class CreateStationAmenities < ActiveRecord::Migration[8.1]
  def change
    create_table :station_amenities do |t|
      t.references :station, null: false, foreign_key: true
      t.references :amenity, null: false, foreign_key: true

      t.timestamps
    end
  end
end
