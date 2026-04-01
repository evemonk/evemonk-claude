class CharacterMarketOrder < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :order_id, presence: true, uniqueness: true

  RANGES = %w[1 10 2 20 3 30 4 40 5 region solarsystem station].freeze
  validates :range, inclusion: { in: RANGES }, allow_nil: true
end
