class CreateCharacterKillmails < ActiveRecord::Migration[8.0]
  def change
    create_table :character_killmails do |t|
      t.bigint :character_id, null: false
      t.bigint :killmail_id, null: false
      t.string :killmail_hash, null: false

      t.timestamps
    end

    add_index :character_killmails, :character_id
    add_index :character_killmails, [:character_id, :killmail_id], unique: true
  end
end
