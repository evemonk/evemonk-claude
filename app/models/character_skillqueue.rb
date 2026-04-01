class CharacterSkillqueue < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :skill_id, presence: true
  validates :queue_position, presence: true
end
