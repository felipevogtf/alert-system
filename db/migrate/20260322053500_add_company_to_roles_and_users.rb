class AddCompanyToRolesAndUsers < ActiveRecord::Migration[8.1]
  def change
    add_reference :roles, :company, null: true, foreign_key: true
    add_reference :users, :company, null: true, foreign_key: true
  end
end
