class Role < ApplicationRecord
  belongs_to :company, optional: true

  has_many :role_permissions, dependent: :destroy
  has_many :permissions, through: :role_permissions
  has_many :users, dependent: :nullify

  validates :name, presence: true
  validates :name, uniqueness: { scope: :company_id }

  scope :global, -> { where(company: nil) }
  scope :for_company, ->(company) { where(company: company) }

  before_destroy :prevent_superadmin_deletion

  def superadmin?
    name == "Superadmin"
  end

  private

  def prevent_superadmin_deletion
    if superadmin?
      errors.add(:base, "El rol Superadmin no puede eliminarse")
      throw :abort
    end
  end
end
