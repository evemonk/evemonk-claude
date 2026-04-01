class CreateCharacters < ActiveRecord::Migration[8.0]
  def change
    create_table :characters do |t|
      t.bigint :character_id, null: false
      t.string :name, null: false
      t.datetime :birthday
      t.bigint :bloodline_id
      t.bigint :corporation_id
      t.bigint :alliance_id
      t.bigint :faction_id
      t.string :description
      t.string :gender
      t.bigint :race_id
      t.float :security_status
      t.string :title
      t.string :px64x64
      t.string :px128x128
      t.string :px256x256
      t.string :px512x512

      t.timestamps
    end

    add_index :characters, :character_id, unique: true
    add_index :characters, :corporation_id
    add_index :characters, :alliance_id
  end
end
