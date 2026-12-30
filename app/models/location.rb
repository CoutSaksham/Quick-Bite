class Location < ApplicationRecord
  DEFAULT_OPENING_TIME = Time.zone.parse("09:00")
  DEFAULT_CLOSING_TIME = Time.zone.parse("22:00")

  has_one :address, as: :addressable, dependent: :destroy
  accepts_nested_attributes_for :address

  validates :name, presence: true

  before_create :set_default_opening_and_closing_times

  private def set_default_opening_and_closing_times
    opening_time ||= DEFAULT_OPENING_TIME
    closing_time ||= DEFAULT_CLOSING_TIME
  end
end
