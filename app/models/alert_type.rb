class AlertType < ApplicationRecord
  belongs_to :store
  belongs_to :company
  has_many :alerts, dependent: :restrict_with_error

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true,
            format: { with: /\A[a-z0-9_]+\z/, message: "solo permite letras minúsculas, números y guiones bajos" }

  before_validation :set_company, on: :create

  private

  def set_company
    self.company_id ||= store&.company_id
  end
end
