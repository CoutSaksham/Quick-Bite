module Admin
  class IngredientsController < ApplicationController
    before_action :set_ingredient, only: %i[ show edit update destroy ]

    # GET /admin/ingredients or /admin/ingredients.json
    def index
      @ingredients = Ingredient.all
    end

    # GET /admin/ingredients/1 or /admin/ingredients/1.json
    def show
    end

    # GET /admin/ingredients/new
    def new
      @ingredient = Ingredient.new
    end

    # GET /admin/ingredients/1/edit
    def edit
    end

    # POST /admin/ingredients or /admin/ingredients.json
    def create
      @ingredient = Ingredient.new(ingredient_params)

      respond_to do |format|
        if @ingredient.save
          format.html { redirect_to admin_ingredient_path(@ingredient), notice: "Ingredient was successfully created." }
          format.json { render :show, status: :created, location: admin_ingredient_url(@ingredient) }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @ingredient.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /admin/ingredients/1 or /admin/ingredients/1.json
    def update
      respond_to do |format|
        if @ingredient.update(ingredient_params)
          format.html { redirect_to admin_ingredient_path(@ingredient), notice: "Ingredient was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: admin_ingredient_url(@ingredient) }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @ingredient.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /admin/ingredients/1 or /admin/ingredients/1.json
    def destroy
      if @ingredient.destroy
        redirect_to admin_ingredients_path,
          notice: "Ingredient was successfully destroyed.",
          status: :see_other
      else
        redirect_to admin_ingredients_path,
          alert: @ingredient.errors.full_messages.to_sentence,
          status: :see_other
      end
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_ingredient
        @ingredient = Ingredient.find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def ingredient_params
        params.expect(ingredient: [ :name, :price, :category, :add_on_quantity ])
      end
  end
end
