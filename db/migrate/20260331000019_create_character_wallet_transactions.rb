class CreateCharacterWalletTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :character_wallet_transactions do |t|
      t.bigint :character_id, null: false
      t.bigint :transaction_id, null: false
      t.bigint :client_id
      t.datetime :transaction_date
      t.boolean :is_buy, default: false
      t.boolean :is_personal, default: true
      t.bigint :journal_ref_id
      t.bigint :location_id
      t.integer :quantity
      t.bigint :type_id
      t.float :unit_price

      t.timestamps
    end

    add_index :character_wallet_transactions, :character_id
    add_index :character_wallet_transactions, :transaction_id, unique: true
  end
end
