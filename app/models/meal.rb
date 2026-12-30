class Meal < ApplicationRecord
  enum :category, DIETARY_CATEGORIES_OPTIONS

  has_many :ingredient_meals, dependent: :destroy
  has_many :ingredients, through: :ingredient_meals

  accepts_nested_attributes_for :ingredient_meals, allow_destroy: true,
    reject_if: ->(attributes) { attributes["ingredient_id"].blank? }

  before_save :set_price
  before_save :set_category

  validates :name, uniqueness: {scope: :active}

  private def set_price
    ingredient_meals_to_save = ingredient_meals.reject(&:marked_for_destruction?)
    self.price = ingredient_meals_to_save.sum do |ingredient_meal|
      ingredient_meal.ingredient.price * ingredient_meal.quantity
    end
  end
  
  private def set_category
    has_non_veg_ingredient = ingredient_meals
      .reject(&:marked_for_destruction?)
      .any? { |ingredient_meal| ingredient_meal.ingredient.non_veg? }

    self.category = has_non_veg_ingredient ? :non_veg : :veg
  end
end
