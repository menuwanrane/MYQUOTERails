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

ActiveRecord::Schema[8.0].define(version: 2025_10_20_092234) do
  create_table "categories", force: :cascade do |t|
    t.string "category_name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
  end

  create_table "philosophers", force: :cascade do |t|
    t.string "fname"
    t.string "lname"
    t.text "sh_biography"
    t.integer "b_year"
    t.integer "d_year"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "quote_categories", force: :cascade do |t|
    t.integer "quote_id"
    t.integer "category_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "quotecategories", force: :cascade do |t|
    t.integer "quote_id", null: false
    t.integer "category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_quotecategories_on_category_id"
    t.index ["quote_id"], name: "index_quotecategories_on_quote_id"
  end

  create_table "quotes", force: :cascade do |t|
    t.text "comment"
    t.boolean "is_public", default: true, null: false
    t.integer "year_publication"
    t.integer "user_id", null: false
    t.integer "philosopher_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "title"
    t.text "description"
    t.text "instructions"
    t.string "quote_text"
    t.integer "category_id", null: false
    t.string "philosopher"
    t.index ["category_id"], name: "index_quotes_on_category_id"
    t.index ["philosopher_id"], name: "index_quotes_on_philosopher_id"
    t.index ["user_id"], name: "index_quotes_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "fname"
    t.string "lname"
    t.string "password_digest"
    t.string "status"
    t.string "email"
    t.boolean "isadmin"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "quotecategories", "categories"
  add_foreign_key "quotecategories", "quotes"
  add_foreign_key "quotes", "categories"
  add_foreign_key "quotes", "philosophers"
  add_foreign_key "quotes", "users"
end
