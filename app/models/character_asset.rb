class CharacterAsset < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :item_id, presence: true, uniqueness: true
  validates :type_id, presence: true

  LOCATION_TYPES = %w[station solar_system item other].freeze
  validates :location_type, inclusion: { in: LOCATION_TYPES }, allow_nil: true
end
