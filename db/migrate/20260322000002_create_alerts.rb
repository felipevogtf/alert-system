class CreateAlerts < ActiveRecord::Migration[8.1]
  def change
    create_table :alerts do |t|
      t.string :title, null: false
      t.text :description
      t.string :images, array: true, default: []
      t.string :videos, array: true, default: []
      t.jsonb :metadata, default: {}
      t.references :alert_type, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end
  end
end
