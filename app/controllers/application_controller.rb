class ApplicationController < ActionController::Base
  include Authentication
  include Pagy::Method
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :authorize_action!

  ACTION_PERMISSION_MAP = {
    "new"  => "create",
    "edit" => "update"
  }.freeze

  private

  def require_global_user!
    unless Current.user.company.nil?
      redirect_to root_path, alert: "No tienes acceso a esta sección."
    end
  end

  def authorize_action!
    action = ACTION_PERMISSION_MAP[action_name] || action_name
    unless Current.user&.can?(action, controller_name)
      redirect_back_or_to root_path, alert: "No tienes permiso para realizar esta acción."
    end
  end

  # Scope para recursos que pertenecen a una compañía.
  # Usuarios globales (sin compañía) ven todo, usuarios de compañía solo ven los suyos.
  def company_scope(model)
    if Current.user.company.nil?
      model.all
    else
      model.where(company: Current.user.company)
    end
  end

  # Asegura que el recurso pertenezca a la compañía del usuario antes de mostrarlo/editarlo.
  def authorize_company!(record)
    return if Current.user.company.nil?
    unless record.company == Current.user.company
      redirect_to root_path, alert: "No tienes acceso a este recurso."
    end
  end
end
