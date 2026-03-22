class Company < ApplicationRecord
  validates :name, presence: true

  has_many :stores, dependent: :destroy
end
