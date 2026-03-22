module Companies
  class UsersController < ApplicationController
    skip_before_action :authorize_action!
    before_action :set_company
    before_action :set_user, only: %i[ show edit update destroy ]

    def index
      @pagy, @users = pagy(:offset, @company.users.includes(:role), limit: 10)
    end

    def show
    end

    def new
      @user = @company.users.new
    end

    def create
      @user = @company.users.new(user_params)

      if @user.save
        redirect_to company_user_path(@company, @user)
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @user.update(user_params_for_update)
        redirect_to company_user_path(@company, @user)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @user == Current.user
        redirect_to company_user_path(@company, @user), alert: "No puedes eliminar tu propio usuario."
        return
      end
      @user.destroy
      redirect_to company_users_path(@company)
    end

    private

    def user_params
      params.expect(user: [ :email_address, :password, :password_confirmation, :role_id ])
    end

    def user_params_for_update
      p = params.expect(user: [ :email_address, :password, :password_confirmation, :role_id ])
      p.delete(:password) if p[:password].blank?
      p.delete(:password_confirmation) if p[:password_confirmation].blank?
      p
    end

    def set_company
      @company = Company.find(params[:company_id])
    end

    def set_user
      @user = @company.users.find(params[:id])
    end
  end
end
