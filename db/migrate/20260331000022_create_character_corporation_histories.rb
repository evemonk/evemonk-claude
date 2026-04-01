class CreateCharacterCorporationHistories < ActiveRecord::Migration[8.0]
  def change
    create_table :character_corporation_histories do |t|
      t.bigint :character_id, null: false
      t.bigint :corporation_id, null: false
      t.bigint :record_id, null: false
      t.boolean :is_deleted, default: false
      t.datetime :start_date

      t.timestamps
    end

    add_index :character_corporation_histories, :character_id
    add_index :character_corporation_histories, [:character_id, :record_id], unique: true
  end
end
