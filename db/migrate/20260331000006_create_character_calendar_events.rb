class CreateCharacterCalendarEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :character_calendar_events do |t|
      t.bigint :character_id, null: false
      t.bigint :event_id, null: false
      t.string :title
      t.datetime :event_date
      t.string :event_response
      t.integer :importance

      t.timestamps
    end

    add_index :character_calendar_events, :character_id
    add_index :character_calendar_events, [:character_id, :event_id], unique: true
  end
end
