class Company < ApplicationRecord
  validates :name, presence: true

  has_many :stores, dependent: :destroy
  has_many :roles, dependent: :destroy
  has_many :users, dependent: :nullify
end
