class AlertsController < ApplicationController
  before_action :set_alert, only: %i[ show edit update destroy ]

  def index
    @pagy, @alerts = pagy(:offset, company_scope(Alert).includes(:alert_type, :store, :company), limit: 10)
  end

  def show
  end

  def edit
  end

  def update
    if @alert.update(alert_params)
      redirect_to @alert
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @alert.destroy
    redirect_to alerts_path
  end

  private

  def alert_params
    params.expect(alert: [ :title, :description, :alert_type_id ])
  end

  def set_alert
    @alert = company_scope(Alert).find(params[:id])
  end
end
