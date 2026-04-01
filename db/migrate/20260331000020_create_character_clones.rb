class CreateCharacterClones < ActiveRecord::Migration[8.0]
  def change
    create_table :character_clones do |t|
      t.bigint :character_id, null: false
      t.bigint :home_location_id
      t.string :home_location_type
      t.datetime :last_clone_jump_date
      t.datetime :last_station_change_date
      t.json :jump_clones, default: []

      t.timestamps
    end

    add_index :character_clones, :character_id, unique: true
  end
end
