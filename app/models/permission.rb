class Permission < ApplicationRecord
  has_many :role_permissions, dependent: :destroy
  has_many :roles, through: :role_permissions

  validates :resource, presence: true
  validates :action, presence: true
  validates :action, uniqueness: { scope: :resource }

  RESOURCES = %w[companies stores alert_types alerts users roles].freeze
  ACTIONS = %w[index show create update destroy].freeze

  def label
    "#{resource}:#{action}"
  end
end
