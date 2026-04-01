class CharacterIndustryJob < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :job_id, presence: true, uniqueness: true

  STATUSES = %w[active cancelled delivered paused ready reverted].freeze
  validates :status, inclusion: { in: STATUSES }, allow_nil: true
end
