class CreateCharacterAttributes < ActiveRecord::Migration[8.0]
  def change
    create_table :character_attributes do |t|
      t.bigint :character_id, null: false
      t.integer :charisma
      t.integer :intelligence
      t.integer :memory
      t.integer :perception
      t.integer :willpower
      t.integer :bonus_remaps
      t.datetime :accrued_remap_cooldown_date
      t.datetime :last_remap_date

      t.timestamps
    end

    add_index :character_attributes, :character_id, unique: true
  end
end
