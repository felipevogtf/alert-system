# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_22_054318) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "alert_types", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.string "slug", default: "", null: false
    t.bigint "store_id", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_alert_types_on_company_id"
    t.index ["slug"], name: "index_alert_types_on_slug", unique: true
    t.index ["store_id"], name: "index_alert_types_on_store_id"
  end

  create_table "alerts", force: :cascade do |t|
    t.bigint "alert_type_id", null: false
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "images", default: [], array: true
    t.jsonb "metadata", default: {}
    t.bigint "store_id", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.string "videos", default: [], array: true
    t.index ["alert_type_id"], name: "index_alerts_on_alert_type_id"
    t.index ["company_id"], name: "index_alerts_on_company_id"
    t.index ["store_id"], name: "index_alerts_on_store_id"
  end

  create_table "companies", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "permissions", force: :cascade do |t|
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.string "resource", null: false
    t.datetime "updated_at", null: false
    t.index ["resource", "action"], name: "index_permissions_on_resource_and_action", unique: true
  end

  create_table "role_permissions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "permission_id", null: false
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.index ["permission_id"], name: "index_role_permissions_on_permission_id"
    t.index ["role_id", "permission_id"], name: "index_role_permissions_on_role_id_and_permission_id", unique: true
    t.index ["role_id"], name: "index_role_permissions_on_role_id"
  end

  create_table "roles", force: :cascade do |t|
    t.bigint "company_id"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_roles_on_company_id"
    t.index ["name", "company_id"], name: "index_roles_on_name_and_company_id", unique: true
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "stores", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.string "name"
    t.string "store_number"
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_stores_on_company_id"
  end

  create_table "users", force: :cascade do |t|
    t.bigint "company_id"
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.bigint "role_id"
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_users_on_company_id"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["role_id"], name: "index_users_on_role_id"
  end

  add_foreign_key "alert_types", "companies"
  add_foreign_key "alert_types", "stores"
  add_foreign_key "alerts", "alert_types"
  add_foreign_key "alerts", "companies"
  add_foreign_key "alerts", "stores"
  add_foreign_key "role_permissions", "permissions"
  add_foreign_key "role_permissions", "roles"
  add_foreign_key "roles", "companies"
  add_foreign_key "sessions", "users"
  add_foreign_key "stores", "companies"
  add_foreign_key "users", "companies"
  add_foreign_key "users", "roles"
end
