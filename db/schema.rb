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

ActiveRecord::Schema[8.0].define(version: 2025_05_01_130602) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "log_entries", force: :cascade do |t|
    t.bigint "source_id"
    t.string "level"
    t.datetime "logged_at"
    t.text "message"
    t.string "request_id"
    t.string "controller"
    t.string "action"
    t.string "method"
    t.string "path"
    t.integer "status"
    t.jsonb "tags", default: []
    t.jsonb "data", default: {}, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["data"], name: "index_log_entries_on_data", using: :gin
    t.index ["source_id", "level", "logged_at"], name: "index_log_entries_on_source_id_and_level_and_logged_at"
    t.index ["source_id", "logged_at"], name: "index_log_entries_on_source_id_and_logged_at"
    t.index ["source_id", "request_id"], name: "index_log_entries_on_source_id_and_request_id"
    t.index ["source_id"], name: "index_log_entries_on_source_id"
    t.index ["tags"], name: "index_log_entries_on_tags", using: :gin
  end

  create_table "sessions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "sources", force: :cascade do |t|
    t.string "name"
    t.string "token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_sources_on_name", unique: true
    t.index ["token"], name: "index_sources_on_token", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "log_entries", "sources"
  add_foreign_key "sessions", "users"
end
