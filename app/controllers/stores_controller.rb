class StoresController < ApplicationController
  before_action :set_store, only: %i[ show edit update destroy ]

  def index
    @pagy, @stores = pagy(:offset, company_scope(Store).includes(:company), limit: 10)
  end

  def show
  end

  def new
    @store = Store.new
    @store.company = Current.user.company if Current.user.company
  end

  def create
    @store = Store.new(store_params)
    @store.company = Current.user.company if Current.user.company

    if @store.save
      redirect_to @store
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @store.update(store_params)
      redirect_to @store
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @store.destroy
    redirect_to stores_path
  end

  private
  def store_params
    params.expect(store: [ :name, :store_number, :company_id ])
  end

  def set_store
    @store = company_scope(Store).find(params[:id])
  end
end
