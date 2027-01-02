class Inventory < ApplicationRecord
  belongs_to :store
  belongs_to :ingredient

  validates :quantity, numericality: {greater_than_equal_to: 0}
  validates :ingredient_id, uniqueness: {scope: :store_id}

  def self.ransackable_attributes(auth_object = nil)
    %w[store_slug]
  end

  def self.ransackable_associations(auth_object = nil)
    ["ingredient", "store"]
  end
end
