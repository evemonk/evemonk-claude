class Corporation < ApplicationRecord
  belongs_to :alliance_record, primary_key: :alliance_id, foreign_key: :alliance_id, class_name: "Alliance", optional: true

  has_many :characters, primary_key: :corporation_id, foreign_key: :corporation_id

  validates :corporation_id, presence: true, uniqueness: true
  validates :name, presence: true
  validates :ticker, presence: true
end
