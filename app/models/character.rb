class Character < ApplicationRecord
  belongs_to :corporation_record, primary_key: :corporation_id, foreign_key: :corporation_id, class_name: "Corporation", optional: true
  belongs_to :alliance_record, primary_key: :alliance_id, foreign_key: :alliance_id, class_name: "Alliance", optional: true

  has_many :assets, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterAsset", dependent: :destroy
  has_many :blueprints, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterBlueprint", dependent: :destroy
  has_many :calendar_events, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterCalendarEvent", dependent: :destroy
  has_many :contacts, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterContact", dependent: :destroy
  has_many :contracts, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterContract", dependent: :destroy
  has_many :fittings, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterFitting", dependent: :destroy
  has_many :industry_jobs, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterIndustryJob", dependent: :destroy
  has_many :killmails, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterKillmail", dependent: :destroy
  has_many :mails, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterMail", dependent: :destroy
  has_many :market_orders, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterMarketOrder", dependent: :destroy
  has_many :notifications, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterNotification", dependent: :destroy
  has_many :planets, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterPlanet", dependent: :destroy
  has_many :skills, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterSkill", dependent: :destroy
  has_many :skillqueue, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterSkillqueue", dependent: :destroy
  has_many :wallet_journals, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterWalletJournal", dependent: :destroy
  has_many :wallet_transactions, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterWalletTransaction", dependent: :destroy
  has_one :jump_clone, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterClone", dependent: :destroy
  has_one :character_attributes, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterAttribute", dependent: :destroy
  has_many :corporation_histories, primary_key: :character_id, foreign_key: :character_id, class_name: "CharacterCorporationHistory", dependent: :destroy

  validates :character_id, presence: true, uniqueness: true
  validates :name, presence: true

  GENDERS = %w[male female].freeze
  validates :gender, inclusion: { in: GENDERS }, allow_nil: true
end
