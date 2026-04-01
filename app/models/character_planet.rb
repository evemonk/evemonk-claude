class CharacterPlanet < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :planet_id, presence: true

  PLANET_TYPES = %w[temperate barren oceanic ice gas lava storm plasma].freeze
  validates :planet_type, inclusion: { in: PLANET_TYPES }, allow_nil: true
end
