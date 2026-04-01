class CreateCharacterContacts < ActiveRecord::Migration[8.0]
  def change
    create_table :character_contacts do |t|
      t.bigint :character_id, null: false
      t.bigint :contact_id, null: false
      t.string :contact_type, null: false
      t.float :standing, default: 0.0
      t.boolean :is_blocked, default: false
      t.boolean :is_watched, default: false
      t.json :label_ids, default: []

      t.timestamps
    end

    add_index :character_contacts, :character_id
    add_index :character_contacts, [:character_id, :contact_id], unique: true
  end
end
