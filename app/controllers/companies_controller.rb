# app/controllers/companies_controller.rb
class CompaniesController < ApplicationController
  before_action :require_global_user!
  before_action :set_company, only: %i[ show edit update destroy ]

  def index
    scope = Current.user.company.nil? ? Company.all : Company.where(id: Current.user.company_id)
    @pagy, @companies = pagy(:offset, scope, limit: 10)
  end

  def show
  end

  def new
    @company = Company.new
  end

  def create
    @company = Company.new(company_params)

    if @company.save
      redirect_to @company
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @company.update(company_params)
      redirect_to @company
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @company.destroy
    redirect_to companies_path
  end

  private
  def company_params
    params.expect(company: [ :name ])
  end

  def set_company
    @company = Company.find(params[:id])
  end
end
