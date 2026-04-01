class CreateAlliances < ActiveRecord::Migration[8.0]
  def change
    create_table :alliances do |t|
      t.bigint :alliance_id, null: false
      t.string :name, null: false
      t.string :ticker, null: false
      t.bigint :creator_corporation_id
      t.bigint :creator_id
      t.datetime :date_founded
      t.bigint :executor_corporation_id
      t.bigint :faction_id
      t.string :px64x64
      t.string :px128x128

      t.timestamps
    end

    add_index :alliances, :alliance_id, unique: true
  end
end
