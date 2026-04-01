class CreateCharacterSkillqueues < ActiveRecord::Migration[8.0]
  def change
    create_table :character_skillqueues do |t|
      t.bigint :character_id, null: false
      t.bigint :skill_id, null: false
      t.integer :queue_position, null: false
      t.integer :finished_level
      t.datetime :finish_date
      t.datetime :start_date
      t.bigint :level_end_sp
      t.bigint :level_start_sp
      t.bigint :training_start_sp

      t.timestamps
    end

    add_index :character_skillqueues, :character_id
    add_index :character_skillqueues, [:character_id, :queue_position], unique: true
  end
end
