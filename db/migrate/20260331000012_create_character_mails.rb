class CreateCharacterMails < ActiveRecord::Migration[8.0]
  def change
    create_table :character_mails do |t|
      t.bigint :character_id, null: false
      t.bigint :mail_id, null: false
      t.bigint :from_id
      t.string :subject
      t.text :body
      t.boolean :is_read, default: false
      t.json :labels, default: []
      t.json :recipients, default: []
      t.datetime :mail_timestamp

      t.timestamps
    end

    add_index :character_mails, :character_id
    add_index :character_mails, [:character_id, :mail_id], unique: true
  end
end
