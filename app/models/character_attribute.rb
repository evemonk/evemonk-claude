class CharacterAttribute < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true, uniqueness: true
end
