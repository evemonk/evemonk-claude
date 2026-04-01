class CreateCharacterAssets < ActiveRecord::Migration[8.0]
  def change
    create_table :character_assets do |t|
      t.bigint :character_id, null: false
      t.bigint :item_id, null: false
      t.bigint :type_id, null: false
      t.bigint :location_id
      t.string :location_flag
      t.string :location_type
      t.integer :quantity
      t.boolean :is_blueprint_copy, default: false
      t.boolean :is_singleton, default: false

      t.timestamps
    end

    add_index :character_assets, :character_id
    add_index :character_assets, :item_id, unique: true
    add_index :character_assets, :type_id
  end
end
