class Alliance < ApplicationRecord
  has_many :corporations, primary_key: :alliance_id, foreign_key: :alliance_id
  has_many :characters, primary_key: :alliance_id, foreign_key: :alliance_id
  has_many :alliance_contacts, primary_key: :alliance_id, foreign_key: :alliance_id, class_name: "AllianceContact", dependent: :destroy

  validates :alliance_id, presence: true, uniqueness: true
  validates :name, presence: true
  validates :ticker, presence: true
end
