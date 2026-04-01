class CreateCharacterContracts < ActiveRecord::Migration[8.0]
  def change
    create_table :character_contracts do |t|
      t.bigint :character_id, null: false
      t.bigint :contract_id, null: false
      t.bigint :acceptor_id
      t.bigint :assignee_id
      t.string :availability
      t.float :buyout
      t.float :collateral
      t.datetime :date_accepted
      t.datetime :date_completed
      t.datetime :date_expired
      t.datetime :date_issued
      t.integer :days_to_complete
      t.bigint :end_location_id
      t.boolean :for_corporation, default: false
      t.bigint :issuer_corporation_id
      t.bigint :issuer_id
      t.float :price
      t.float :reward
      t.bigint :start_location_id
      t.string :status
      t.string :title
      t.string :contract_type
      t.float :volume

      t.timestamps
    end

    add_index :character_contracts, :character_id
    add_index :character_contracts, :contract_id, unique: true
  end
end
