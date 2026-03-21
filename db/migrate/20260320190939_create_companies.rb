# db/migrate/20260320190939_create_companies.rb
class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.string :name
      t.timestamps
    end
  end
end
