class CreateCharacterNotifications < ActiveRecord::Migration[8.0]
  def change
    create_table :character_notifications do |t|
      t.bigint :character_id, null: false
      t.bigint :notification_id, null: false
      t.bigint :sender_id
      t.string :sender_type
      t.string :notification_type
      t.text :notification_text
      t.boolean :is_read, default: false
      t.datetime :notification_timestamp

      t.timestamps
    end

    add_index :character_notifications, :character_id
    add_index :character_notifications, [:character_id, :notification_id], unique: true
  end
end
