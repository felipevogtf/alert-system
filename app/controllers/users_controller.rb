class UsersController < ApplicationController
  before_action :set_user, only: %i[ show edit update destroy ]

  def index
    @pagy, @users = pagy(:offset, company_scope(User).includes(:role, :company), limit: 10)
  end

  def show
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.company = Current.user.company if Current.user.company

    if @user.save
      redirect_to @user
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @user.update(user_params_for_update)
      redirect_to @user
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @user == Current.user
      redirect_to @user, alert: "No puedes eliminar tu propio usuario."
      return
    end
    @user.destroy
    redirect_to users_path
  end

  private

  def user_params
    params.expect(user: [ :email_address, :password, :password_confirmation, :role_id, :company_id ])
  end

  def user_params_for_update
    p = params.expect(user: [ :email_address, :password, :password_confirmation, :role_id, :company_id ])
    p.delete(:password) if p[:password].blank?
    p.delete(:password_confirmation) if p[:password_confirmation].blank?
    p
  end

  def set_user
    @user = User.find(params[:id])
  end
end
