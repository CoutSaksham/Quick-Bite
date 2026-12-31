class Inventory < ApplicationRecord
  belongs_to :store
  belongs_to :ingredient

  validates :quantity, numericality: {greater_than_equal_to: 0}
  validates :ingredient_id, uniqueness: {scope: :store_id}
end
