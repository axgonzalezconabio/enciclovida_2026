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

ActiveRecord::Schema[8.1].define(version: 2026_05_13_163908) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "solid_cache_entries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.string "key", null: false
    t.binary "value", null: false
    t.index ["expires_at"], name: "index_solid_cache_entries_on_expires_at"
    t.index ["key"], name: "index_solid_cache_entries_on_key", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "apellido"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.integer "failed_attempts", default: 0
    t.string "first_name"
    t.string "grado_academico"
    t.string "institucion"
    t.string "institution"
    t.string "last_name"
    t.datetime "locked_at"
    t.string "nombre"
    t.text "observations"
    t.string "password_digest", null: false
    t.integer "rol_id"
    t.datetime "updated_at", null: false
    t.string "usuario"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "sessions", "users"
end
