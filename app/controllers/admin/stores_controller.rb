module Admin
  class StoresController < ApplicationController
    before_action :set_store, only: %i[ show edit update destroy ]

    # GET /stores or /stores.json
    def index
      @stores = Store.all.includes(:address)
    end

    # GET /stores/1 or /stores/1.json
    def show
      @address = @store.address
    end

    # GET /stores/new
    def new
      @store = Store.new
      @store.build_address
    end

    # GET /stores/1/edit
    def edit
      @store.build_address unless @store.address
    end

    # POST /stores or /stores.json
    def create
      @store = Store.new(store_params)

      respond_to do |format|
        if @store.save
          format.html { redirect_to admin_store_path(@store), notice: "Store was successfully created." }
          format.json { render :show, status: :created, store: @store }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @store.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /stores/1 or /stores/1.json
    def update
      respond_to do |format|
        if @store.update(store_params)
          format.html { redirect_to admin_store_path(@store), notice: "Store was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, store: @store }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @store.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /stores/1 or /stores/1.json
    def destroy
      if @store.destroy
        redirect_to admin_stores_path,
          notice: "store was successfully destroyed.",
          status: :see_other
      else
        redirect_to admin_stores_path,
          alert: @store.errors.full_messages.to_sentence,
          status: :see_other
      end
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_store
        @store = Store.find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def store_params
        params.expect(store: [ :name, :opening_time, :closing_time, :is_default, address_attributes: [ :address_line_1, :address_line_2, 
                                                                              :city, :state, :country, :postal_code ] ])
      end
  end
end
