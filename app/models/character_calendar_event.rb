class CharacterCalendarEvent < ApplicationRecord
  belongs_to :character, primary_key: :character_id, foreign_key: :character_id

  validates :character_id, presence: true
  validates :event_id, presence: true

  EVENT_RESPONSES = %w[declined not_responded accepted tentative].freeze
  validates :event_response, inclusion: { in: EVENT_RESPONSES }, allow_nil: true
end
