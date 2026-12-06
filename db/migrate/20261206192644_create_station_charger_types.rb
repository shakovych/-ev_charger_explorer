class CreateStationChargerTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :station_charger_types do |t|
      t.references :station, null: false, foreign_key: true
      t.references :charger_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
