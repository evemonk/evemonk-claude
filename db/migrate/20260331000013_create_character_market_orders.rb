class CreateCharacterMarketOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :character_market_orders do |t|
      t.bigint :character_id, null: false
      t.bigint :order_id, null: false
      t.integer :duration
      t.float :escrow
      t.boolean :is_buy_order, default: false
      t.boolean :is_corporation, default: false
      t.datetime :issued
      t.bigint :location_id
      t.integer :min_volume
      t.float :price
      t.string :range
      t.bigint :region_id
      t.bigint :type_id
      t.integer :volume_remain
      t.integer :volume_total

      t.timestamps
    end

    add_index :character_market_orders, :character_id
    add_index :character_market_orders, :order_id, unique: true
  end
end
