class CreateCharacterFittings < ActiveRecord::Migration[8.0]
  def change
    create_table :character_fittings do |t|
      t.bigint :character_id, null: false
      t.bigint :fitting_id, null: false
      t.string :name, null: false
      t.string :description
      t.bigint :ship_type_id, null: false
      t.json :items, default: []

      t.timestamps
    end

    add_index :character_fittings, :character_id
    add_index :character_fittings, [:character_id, :fitting_id], unique: true
  end
end
