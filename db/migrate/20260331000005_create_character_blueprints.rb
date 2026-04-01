class CreateCharacterBlueprints < ActiveRecord::Migration[8.0]
  def change
    create_table :character_blueprints do |t|
      t.bigint :character_id, null: false
      t.bigint :item_id, null: false
      t.bigint :type_id, null: false
      t.bigint :location_id
      t.string :location_flag
      t.integer :quantity
      t.integer :time_efficiency
      t.integer :material_efficiency
      t.integer :runs

      t.timestamps
    end

    add_index :character_blueprints, :character_id
    add_index :character_blueprints, :item_id, unique: true
  end
end
