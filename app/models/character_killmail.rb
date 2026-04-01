class CharacterKillmail < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :killmail_id, presence: true
  validates :killmail_hash, presence: true
end
