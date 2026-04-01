class CharacterContract < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :contract_id, presence: true, uniqueness: true

  STATUSES = %w[outstanding in_progress finished_issuer finished_contractor finished cancelled rejected failed deleted reversed].freeze
  CONTRACT_TYPES = %w[unknown item_exchange auction courier loan].freeze
  AVAILABILITIES = %w[public personal corporation alliance].freeze

  validates :status, inclusion: { in: STATUSES }, allow_nil: true
  validates :contract_type, inclusion: { in: CONTRACT_TYPES }, allow_nil: true
  validates :availability, inclusion: { in: AVAILABILITIES }, allow_nil: true
end
