class AlertTypesController < ApplicationController
  before_action :set_alert_type, only: %i[ show edit update destroy ]

  def index
    @pagy, @alert_types = pagy(:offset, company_scope(AlertType).includes(:store, :company), limit: 10)
  end

  def show
  end

  def new
    @alert_type = AlertType.new
    @alert_type.store = company_scope(Store).first if Current.user.company
  end

  def create
    @alert_type = AlertType.new(alert_type_params)
    @alert_type.company = Current.user.company if Current.user.company

    if @alert_type.save
      redirect_to @alert_type
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @alert_type.update(alert_type_params)
      redirect_to @alert_type
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @alert_type.destroy
    redirect_to alert_types_path
  end

  private

  def alert_type_params
    params.expect(alert_type: [ :name, :slug, :description, :store_id ])
  end

  def set_alert_type
    @alert_type = company_scope(AlertType).find(params[:id])
  end
end
