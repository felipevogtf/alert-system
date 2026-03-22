class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  belongs_to :role, optional: true
  belongs_to :company, optional: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  def superadmin?
    company_id.nil? && role&.name == "Superadmin"
  end

  def can?(action, resource)
    return true if superadmin?
    role&.permissions&.exists?(action: action.to_s, resource: resource.to_s) || false
  end
end
