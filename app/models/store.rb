class Store < ApplicationRecord
  validates :name, presence: true
  validates :store_number, presence: true
  validates :company_id, presence: true

  belongs_to :company
end
