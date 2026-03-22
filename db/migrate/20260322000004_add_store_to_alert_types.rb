class AddStoreToAlertTypes < ActiveRecord::Migration[8.1]
  def change
    add_reference :alert_types, :store, null: false, foreign_key: true
  end
end
