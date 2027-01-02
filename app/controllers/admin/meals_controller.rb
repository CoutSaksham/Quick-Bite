module Admin
  class MealsController < BaseAdminController
    before_action :set_meal, only: %i[ show edit update destroy ]
    before_action :set_ingredients, only: %i[ new create edit update ]

    # GET /admin/meals or /admin/meals.json
    def index
      @meals = Meal.all
    end

    # GET /admin/meals/1 or /admin/meals/1.json
    def show
    end

    # GET /admin/meals/new
    def new
      @meal = Meal.new
      @meal.ingredient_meals.build
    end

    # GET /admin/meals/1/edit
    def edit
      @meal.ingredient_meals.build if @meal.ingredient_meals.empty?
    end

    # POST /admin/meals or /admin/meals.json
    def create
      @meal = Meal.new(meal_params)

      respond_to do |format|
        if @meal.save
          notice = if @meal.made_inactive_due_to_duplicate?
            "Meal made inactive since a meal with the same name is already active"
          else
            "Meal was successfully created."
          end
          format.html { redirect_to admin_meal_path(@meal), notice: notice }
          format.json { render :show, status: :created, location: admin_meal_url(@meal) }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @meal.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /admin/meals/1 or /admin/meals/1.json
    def update
      respond_to do |format|
        if @meal.update(meal_params)
          format.html { redirect_to admin_meal_path(@meal), notice: "Meal was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: admin_meal_url(@meal) }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @meal.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /admin/meals/1 or /admin/meals/1.json
    def destroy
      if @meal.destroy
        redirect_to admin_meals_path,
          notice: "Meal was successfully destroyed.",
          status: :see_other
      else
        redirect_to admin_meals_path,
          alert: @meal.errors.full_messages.to_sentence,
          status: :see_other
      end
    end

    private
      def set_meal
        @meal = Meal.find(params.expect(:id))
      end

      def set_ingredients
        @ingredients = Ingredient.order(:name)
      end

      def meal_params
        params.expect(meal: [
          :name, :price, :category, :active,
          ingredient_meals_attributes: [[ :id, :ingredient_id, :quantity, :_destroy ]]
        ])
      end
  end
end
