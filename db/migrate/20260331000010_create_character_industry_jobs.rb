class CreateCharacterIndustryJobs < ActiveRecord::Migration[8.0]
  def change
    create_table :character_industry_jobs do |t|
      t.bigint :character_id, null: false
      t.bigint :job_id, null: false
      t.integer :activity_id
      t.bigint :blueprint_id
      t.bigint :blueprint_location_id
      t.bigint :blueprint_type_id
      t.bigint :completed_character_id
      t.datetime :completed_date
      t.float :cost
      t.integer :duration
      t.datetime :end_date
      t.bigint :facility_id
      t.bigint :installer_id
      t.integer :licensed_runs
      t.bigint :output_location_id
      t.datetime :pause_date
      t.float :probability
      t.bigint :product_type_id
      t.integer :runs
      t.datetime :start_date
      t.bigint :station_id
      t.string :status
      t.integer :successful_runs

      t.timestamps
    end

    add_index :character_industry_jobs, :character_id
    add_index :character_industry_jobs, :job_id, unique: true
  end
end
