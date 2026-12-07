class CreateReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :reviews do |t|
      t.string :title
      t.text :body
      t.integer :rating

      t.references :station, null: false, foreign_key: true

      t.timestamps
    end
  end
end
