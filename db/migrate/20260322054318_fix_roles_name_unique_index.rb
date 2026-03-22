class FixRolesNameUniqueIndex < ActiveRecord::Migration[8.1]
  def change
    remove_index :roles, :name
    add_index :roles, [ :name, :company_id ], unique: true
  end
end
