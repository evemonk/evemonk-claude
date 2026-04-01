# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_31_000022) do
  create_table "alliances", force: :cascade do |t|
    t.bigint "alliance_id", null: false
    t.datetime "created_at", null: false
    t.bigint "creator_corporation_id"
    t.bigint "creator_id"
    t.datetime "date_founded"
    t.bigint "executor_corporation_id"
    t.bigint "faction_id"
    t.string "name", null: false
    t.string "px128x128"
    t.string "px64x64"
    t.string "ticker", null: false
    t.datetime "updated_at", null: false
    t.index ["alliance_id"], name: "index_alliances_on_alliance_id", unique: true
  end

  create_table "character_assets", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.boolean "is_blueprint_copy", default: false
    t.boolean "is_singleton", default: false
    t.bigint "item_id", null: false
    t.string "location_flag"
    t.bigint "location_id"
    t.string "location_type"
    t.integer "quantity"
    t.bigint "type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_assets_on_character_id"
    t.index ["item_id"], name: "index_character_assets_on_item_id", unique: true
    t.index ["type_id"], name: "index_character_assets_on_type_id"
  end

  create_table "character_attributes", force: :cascade do |t|
    t.datetime "accrued_remap_cooldown_date"
    t.integer "bonus_remaps"
    t.bigint "character_id", null: false
    t.integer "charisma"
    t.datetime "created_at", null: false
    t.integer "intelligence"
    t.datetime "last_remap_date"
    t.integer "memory"
    t.integer "perception"
    t.datetime "updated_at", null: false
    t.integer "willpower"
    t.index ["character_id"], name: "index_character_attributes_on_character_id", unique: true
  end

  create_table "character_blueprints", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.bigint "item_id", null: false
    t.string "location_flag"
    t.bigint "location_id"
    t.integer "material_efficiency"
    t.integer "quantity"
    t.integer "runs"
    t.integer "time_efficiency"
    t.bigint "type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_blueprints_on_character_id"
    t.index ["item_id"], name: "index_character_blueprints_on_item_id", unique: true
  end

  create_table "character_calendar_events", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.datetime "event_date"
    t.bigint "event_id", null: false
    t.string "event_response"
    t.integer "importance"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["character_id", "event_id"], name: "index_character_calendar_events_on_character_id_and_event_id", unique: true
    t.index ["character_id"], name: "index_character_calendar_events_on_character_id"
  end

  create_table "character_clones", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.bigint "home_location_id"
    t.string "home_location_type"
    t.json "jump_clones", default: []
    t.datetime "last_clone_jump_date"
    t.datetime "last_station_change_date"
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_clones_on_character_id", unique: true
  end

  create_table "character_contacts", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.bigint "contact_id", null: false
    t.string "contact_type", null: false
    t.datetime "created_at", null: false
    t.boolean "is_blocked", default: false
    t.boolean "is_watched", default: false
    t.json "label_ids", default: []
    t.float "standing", default: 0.0
    t.datetime "updated_at", null: false
    t.index ["character_id", "contact_id"], name: "index_character_contacts_on_character_id_and_contact_id", unique: true
    t.index ["character_id"], name: "index_character_contacts_on_character_id"
  end

  create_table "character_contracts", force: :cascade do |t|
    t.bigint "acceptor_id"
    t.bigint "assignee_id"
    t.string "availability"
    t.float "buyout"
    t.bigint "character_id", null: false
    t.float "collateral"
    t.bigint "contract_id", null: false
    t.string "contract_type"
    t.datetime "created_at", null: false
    t.datetime "date_accepted"
    t.datetime "date_completed"
    t.datetime "date_expired"
    t.datetime "date_issued"
    t.integer "days_to_complete"
    t.bigint "end_location_id"
    t.boolean "for_corporation", default: false
    t.bigint "issuer_corporation_id"
    t.bigint "issuer_id"
    t.float "price"
    t.float "reward"
    t.bigint "start_location_id"
    t.string "status"
    t.string "title"
    t.datetime "updated_at", null: false
    t.float "volume"
    t.index ["character_id"], name: "index_character_contracts_on_character_id"
    t.index ["contract_id"], name: "index_character_contracts_on_contract_id", unique: true
  end

  create_table "character_corporation_histories", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.bigint "corporation_id", null: false
    t.datetime "created_at", null: false
    t.boolean "is_deleted", default: false
    t.bigint "record_id", null: false
    t.datetime "start_date"
    t.datetime "updated_at", null: false
    t.index ["character_id", "record_id"], name: "idx_on_character_id_record_id_1e8116d79e", unique: true
    t.index ["character_id"], name: "index_character_corporation_histories_on_character_id"
  end

  create_table "character_fittings", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.string "description"
    t.bigint "fitting_id", null: false
    t.json "items", default: []
    t.string "name", null: false
    t.bigint "ship_type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id", "fitting_id"], name: "index_character_fittings_on_character_id_and_fitting_id", unique: true
    t.index ["character_id"], name: "index_character_fittings_on_character_id"
  end

  create_table "character_industry_jobs", force: :cascade do |t|
    t.integer "activity_id"
    t.bigint "blueprint_id"
    t.bigint "blueprint_location_id"
    t.bigint "blueprint_type_id"
    t.bigint "character_id", null: false
    t.bigint "completed_character_id"
    t.datetime "completed_date"
    t.float "cost"
    t.datetime "created_at", null: false
    t.integer "duration"
    t.datetime "end_date"
    t.bigint "facility_id"
    t.bigint "installer_id"
    t.bigint "job_id", null: false
    t.integer "licensed_runs"
    t.bigint "output_location_id"
    t.datetime "pause_date"
    t.float "probability"
    t.bigint "product_type_id"
    t.integer "runs"
    t.datetime "start_date"
    t.bigint "station_id"
    t.string "status"
    t.integer "successful_runs"
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_industry_jobs_on_character_id"
    t.index ["job_id"], name: "index_character_industry_jobs_on_job_id", unique: true
  end

  create_table "character_killmails", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.string "killmail_hash", null: false
    t.bigint "killmail_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id", "killmail_id"], name: "index_character_killmails_on_character_id_and_killmail_id", unique: true
    t.index ["character_id"], name: "index_character_killmails_on_character_id"
  end

  create_table "character_mails", force: :cascade do |t|
    t.text "body"
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.bigint "from_id"
    t.boolean "is_read", default: false
    t.json "labels", default: []
    t.bigint "mail_id", null: false
    t.datetime "mail_timestamp"
    t.json "recipients", default: []
    t.string "subject"
    t.datetime "updated_at", null: false
    t.index ["character_id", "mail_id"], name: "index_character_mails_on_character_id_and_mail_id", unique: true
    t.index ["character_id"], name: "index_character_mails_on_character_id"
  end

  create_table "character_market_orders", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.integer "duration"
    t.float "escrow"
    t.boolean "is_buy_order", default: false
    t.boolean "is_corporation", default: false
    t.datetime "issued"
    t.bigint "location_id"
    t.integer "min_volume"
    t.bigint "order_id", null: false
    t.float "price"
    t.string "range"
    t.bigint "region_id"
    t.bigint "type_id"
    t.datetime "updated_at", null: false
    t.integer "volume_remain"
    t.integer "volume_total"
    t.index ["character_id"], name: "index_character_market_orders_on_character_id"
    t.index ["order_id"], name: "index_character_market_orders_on_order_id", unique: true
  end

  create_table "character_notifications", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.boolean "is_read", default: false
    t.bigint "notification_id", null: false
    t.text "notification_text"
    t.datetime "notification_timestamp"
    t.string "notification_type"
    t.bigint "sender_id"
    t.string "sender_type"
    t.datetime "updated_at", null: false
    t.index ["character_id", "notification_id"], name: "idx_on_character_id_notification_id_c15b4893b6", unique: true
    t.index ["character_id"], name: "index_character_notifications_on_character_id"
  end

  create_table "character_planets", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.datetime "last_update"
    t.integer "num_pins"
    t.bigint "owner_id"
    t.bigint "planet_id", null: false
    t.string "planet_type"
    t.bigint "solar_system_id"
    t.datetime "updated_at", null: false
    t.integer "upgrade_level"
    t.index ["character_id", "planet_id"], name: "index_character_planets_on_character_id_and_planet_id", unique: true
    t.index ["character_id"], name: "index_character_planets_on_character_id"
  end

  create_table "character_skillqueues", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.datetime "finish_date"
    t.integer "finished_level"
    t.bigint "level_end_sp"
    t.bigint "level_start_sp"
    t.integer "queue_position", null: false
    t.bigint "skill_id", null: false
    t.datetime "start_date"
    t.bigint "training_start_sp"
    t.datetime "updated_at", null: false
    t.index ["character_id", "queue_position"], name: "index_character_skillqueues_on_character_id_and_queue_position", unique: true
    t.index ["character_id"], name: "index_character_skillqueues_on_character_id"
  end

  create_table "character_skills", force: :cascade do |t|
    t.integer "active_skill_level"
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.bigint "skill_id", null: false
    t.bigint "skillpoints_in_skill"
    t.integer "trained_skill_level"
    t.datetime "updated_at", null: false
    t.index ["character_id", "skill_id"], name: "index_character_skills_on_character_id_and_skill_id", unique: true
    t.index ["character_id"], name: "index_character_skills_on_character_id"
  end

  create_table "character_wallet_journals", force: :cascade do |t|
    t.float "amount"
    t.float "balance"
    t.bigint "character_id", null: false
    t.bigint "context_id"
    t.string "context_id_type"
    t.datetime "created_at", null: false
    t.string "description"
    t.datetime "entry_date"
    t.bigint "entry_id", null: false
    t.bigint "first_party_id"
    t.string "reason"
    t.string "ref_type"
    t.bigint "second_party_id"
    t.float "tax"
    t.bigint "tax_receiver_id"
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_wallet_journals_on_character_id"
    t.index ["entry_id"], name: "index_character_wallet_journals_on_entry_id", unique: true
  end

  create_table "character_wallet_transactions", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.bigint "client_id"
    t.datetime "created_at", null: false
    t.boolean "is_buy", default: false
    t.boolean "is_personal", default: true
    t.bigint "journal_ref_id"
    t.bigint "location_id"
    t.integer "quantity"
    t.datetime "transaction_date"
    t.bigint "transaction_id", null: false
    t.bigint "type_id"
    t.float "unit_price"
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_wallet_transactions_on_character_id"
    t.index ["transaction_id"], name: "index_character_wallet_transactions_on_transaction_id", unique: true
  end

  create_table "characters", force: :cascade do |t|
    t.bigint "alliance_id"
    t.datetime "birthday"
    t.bigint "bloodline_id"
    t.bigint "character_id", null: false
    t.bigint "corporation_id"
    t.datetime "created_at", null: false
    t.string "description"
    t.bigint "faction_id"
    t.string "gender"
    t.string "name", null: false
    t.string "px128x128"
    t.string "px256x256"
    t.string "px512x512"
    t.string "px64x64"
    t.bigint "race_id"
    t.float "security_status"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["alliance_id"], name: "index_characters_on_alliance_id"
    t.index ["character_id"], name: "index_characters_on_character_id", unique: true
    t.index ["corporation_id"], name: "index_characters_on_corporation_id"
  end

  create_table "corporations", force: :cascade do |t|
    t.bigint "alliance_id"
    t.bigint "ceo_id"
    t.bigint "corporation_id", null: false
    t.datetime "created_at", null: false
    t.bigint "creator_id"
    t.datetime "date_founded"
    t.string "description"
    t.bigint "faction_id"
    t.bigint "home_station_id"
    t.integer "member_count"
    t.string "name", null: false
    t.float "shares"
    t.float "tax_rate"
    t.string "ticker", null: false
    t.datetime "updated_at", null: false
    t.string "url"
    t.boolean "war_eligible"
    t.index ["alliance_id"], name: "index_corporations_on_alliance_id"
    t.index ["corporation_id"], name: "index_corporations_on_corporation_id", unique: true
  end
end
