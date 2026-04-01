class CreateCharacterSkills < ActiveRecord::Migration[8.0]
  def change
    create_table :character_skills do |t|
      t.bigint :character_id, null: false
      t.bigint :skill_id, null: false
      t.integer :active_skill_level
      t.integer :trained_skill_level
      t.bigint :skillpoints_in_skill

      t.timestamps
    end

    add_index :character_skills, :character_id
    add_index :character_skills, [:character_id, :skill_id], unique: true
  end
end
