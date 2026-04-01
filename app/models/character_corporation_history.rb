class CharacterCorporationHistory < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :corporation_id, presence: true
  validates :record_id, presence: true
end
