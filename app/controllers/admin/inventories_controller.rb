module Admin
  class InventoriesController < BaseAdminController
    before_action :set_inventory, only: %i[ show edit update destroy ]

    # GET /admin/inventories or /admin/inventories.json
    def index
      @inventories = Inventory.all
    end

    # GET /admin/inventories/1 or /admin/inventories/1.json
    def show
    end

    # GET /admin/inventories/new
    def new
      @inventory = Inventory.new
    end

    # GET /admin/inventories/1/edit
    def edit
    end

    # POST /admin/inventories or /admin/inventories.json
    def create
      @inventory = Inventory.new(inventory_params)

      respond_to do |format|
        if @inventory.save
          format.html { redirect_to admin_inventory_path(@inventory), notice: "Inventory was successfully created." }
          format.json { render :show, status: :created, location: admin_inventory_url(@inventory) }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @inventory.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /admin/inventories/1 or /admin/inventories/1.json
    def update
      respond_to do |format|
        if @inventory.update(inventory_params)
          format.html { redirect_to admin_inventory_path(@inventory), notice: "Inventory was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: admin_inventory_url(@inventory) }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @inventory.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /admin/inventories/1 or /admin/inventories/1.json
    def destroy
      @inventory.destroy!

      respond_to do |format|
        format.html { redirect_to admin_inventories_path, notice: "Inventory was successfully destroyed.", status: :see_other }
        format.json { head :no_content }
      end
    end

    private
      def set_inventory
        @inventory = Inventory.find(params.expect(:id))
      end

      def inventory_params
        params.expect(inventory: [ :store_id, :ingredient_id, :quantity ])
      end
  end
end
