class Store < ApplicationRecord
  DEFAULT_OPENING_TIME = Time.zone.parse("09:00")
  DEFAULT_CLOSING_TIME = Time.zone.parse("22:00")

  has_one :address, as: :addressable, dependent: :destroy
  accepts_nested_attributes_for :address
  has_many :inventories, dependent: :destroy

  validates :name, presence: true

  before_save :set_default_opening_and_closing_times
  before_save :set_slug
  before_save :reset_default_store, if: :is_default?

  def self.ransackable_attributes(auth_object = nil)
    %w[slug]
  end

  def self.ransackable_associations(auth_object = nil)
    ["address", "inventories"]
  end

  private def set_default_opening_and_closing_times
    self.opening_time ||= DEFAULT_OPENING_TIME
    self.closing_time ||= DEFAULT_CLOSING_TIME
  end

  private def set_slug
    self.slug = create_slug
  end

  private def create_slug
    name.downcase.gsub(' ', '-')
  end

  private def reset_default_store
    Store.where(is_default: true).where.not(id: id).update_all(is_default: false)
  end
end
