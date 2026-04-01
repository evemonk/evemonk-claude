class CreateCorporations < ActiveRecord::Migration[8.0]
  def change
    create_table :corporations do |t|
      t.bigint :corporation_id, null: false
      t.string :name, null: false
      t.string :ticker, null: false
      t.bigint :alliance_id
      t.bigint :ceo_id
      t.bigint :creator_id
      t.datetime :date_founded
      t.string :description
      t.bigint :faction_id
      t.bigint :home_station_id
      t.integer :member_count
      t.float :shares
      t.float :tax_rate
      t.string :url
      t.boolean :war_eligible

      t.timestamps
    end

    add_index :corporations, :corporation_id, unique: true
    add_index :corporations, :alliance_id
  end
end
