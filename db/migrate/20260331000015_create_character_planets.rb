class CreateCharacterPlanets < ActiveRecord::Migration[8.0]
  def change
    create_table :character_planets do |t|
      t.bigint :character_id, null: false
      t.bigint :planet_id, null: false
      t.bigint :solar_system_id
      t.string :planet_type
      t.bigint :owner_id
      t.integer :num_pins
      t.integer :upgrade_level
      t.datetime :last_update

      t.timestamps
    end

    add_index :character_planets, :character_id
    add_index :character_planets, [:character_id, :planet_id], unique: true
  end
end
