class CreateCharacterWalletJournals < ActiveRecord::Migration[8.0]
  def change
    create_table :character_wallet_journals do |t|
      t.bigint :character_id, null: false
      t.bigint :entry_id, null: false
      t.float :amount
      t.float :balance
      t.bigint :context_id
      t.string :context_id_type
      t.datetime :entry_date
      t.string :description
      t.bigint :first_party_id
      t.string :reason
      t.string :ref_type
      t.bigint :second_party_id
      t.float :tax
      t.bigint :tax_receiver_id

      t.timestamps
    end

    add_index :character_wallet_journals, :character_id
    add_index :character_wallet_journals, :entry_id, unique: true
  end
end
