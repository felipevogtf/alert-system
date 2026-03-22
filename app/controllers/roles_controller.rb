class RolesController < ApplicationController
  before_action :set_role, only: %i[ show edit update destroy ]
  skip_before_action :authorize_action!, only: :options

  def index
    @pagy, @roles = pagy(:offset, company_scope(Role).includes(:company), limit: 10)
  end

  def options
    roles = if params[:company_id].present?
      Role.where(company_id: params[:company_id])
    else
      Role.global
    end
    render json: roles.order(:name).select(:id, :name)
  end

  def show
  end

  def new
    @role = Role.new
  end

  def create
    @role = Role.new(role_params)
    @role.company = Current.user.company if Current.user.company

    if @role.save
      redirect_to @role
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @role.update(role_params)
      redirect_to @role
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @role == Current.user.role
      redirect_to @role, alert: "No puedes eliminar tu propio rol."
      return
    end
    if @role.destroy
      redirect_to roles_path
    else
      redirect_to @role, alert: @role.errors.full_messages.first
    end
  end

  private

  def role_params
    permitted = params.expect(role: [ :name, :description, :company_id, { permission_ids: [] } ])
    if Current.user.company && permitted[:permission_ids]
      company_permission_ids = Permission.where(resource: "companies").pluck(:id).map(&:to_s)
      permitted[:permission_ids] = permitted[:permission_ids].reject { |id| company_permission_ids.include?(id.to_s) }
    end
    permitted
  end

  def set_role
    @role = Role.find(params[:id])
  end
end
