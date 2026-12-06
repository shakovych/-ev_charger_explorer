class CreateChargerTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :charger_types do |t|
      t.string :name
      t.string :level

      t.timestamps
    end
  end
end
