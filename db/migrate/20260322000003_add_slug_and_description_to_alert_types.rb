class AddSlugAndDescriptionToAlertTypes < ActiveRecord::Migration[8.1]
  def change
    add_column :alert_types, :slug, :string, null: false, default: ""
    add_column :alert_types, :description, :text
    add_index :alert_types, :slug, unique: true
  end
end
