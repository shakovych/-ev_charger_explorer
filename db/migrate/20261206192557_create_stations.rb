class CreateStations < ActiveRecord::Migration[8.0]
  def change
    create_table :stations do |t|
      t.string :name
      t.string :address
      t.string :city
      t.string :province

      t.decimal :latitude, precision: 10, scale: 6
      t.decimal :longitude, precision: 10, scale: 6

      t.references :network, null: false, foreign_key: true

      t.timestamps
    end
  end
end
