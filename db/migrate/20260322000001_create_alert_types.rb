class CreateAlertTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :alert_types do |t|
      t.string :name, null: false
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end
  end
end
