class CharacterContact < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :contact_id, presence: true
  validates :contact_type, presence: true

  CONTACT_TYPES = %w[character corporation alliance faction].freeze
  validates :contact_type, inclusion: { in: CONTACT_TYPES }
end
