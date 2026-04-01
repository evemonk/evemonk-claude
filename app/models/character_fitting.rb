class CharacterFitting < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :fitting_id, presence: true
  validates :name, presence: true
  validates :ship_type_id, presence: true
end
