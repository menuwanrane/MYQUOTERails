class AddCategoryToQuotes < ActiveRecord::Migration[7.1]
  def change
    add_reference :quotes, :category, null: true, foreign_key: true
  end
end
