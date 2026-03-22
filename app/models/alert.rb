class Alert < ApplicationRecord
  belongs_to :alert_type
  belongs_to :store
  belongs_to :company

  validates :title, presence: true
  validates :alert_type, presence: true
  validates :store, presence: true

  before_validation :set_company, on: :create

  private

  def set_company
    self.company_id ||= store&.company_id
  end
end
