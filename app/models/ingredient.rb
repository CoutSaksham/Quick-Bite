class Ingredient < ApplicationRecord
  enum :category, DIETARY_CATEGORIES_OPTIONS

  has_many :ingredient_meals, dependent: :restrict_with_error
  has_many :inventories, dependent: :restrict_with_error

  validates :add_on_quantity, numericality: {greater_than_or_equal_to: 0}
end
