module Companies
  class RolesController < ApplicationController
    skip_before_action :authorize_action!
    before_action :set_company
    before_action :set_role, only: %i[ show edit update destroy ]

    def index
      @pagy, @roles = pagy(:offset, @company.roles, limit: 10)
    end

    def show
    end

    def new
      @role = @company.roles.new
    end

    def create
      @role = @company.roles.new(role_params)

      if @role.save
        redirect_to company_role_path(@company, @role)
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @role.update(role_params)
        redirect_to company_role_path(@company, @role)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @role.destroy
        redirect_to company_roles_path(@company)
      else
        redirect_to company_role_path(@company, @role), alert: @role.errors.full_messages.first
      end
    end

    private

    def role_params
      params.expect(role: [ :name, :description, { permission_ids: [] } ])
    end

    def set_company
      @company = Company.find(params[:company_id])
    end

    def set_role
      @role = @company.roles.find(params[:id])
    end
  end
end
