class CreateQuoteCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :quote_categories do |t|
      t.integer :quote_id
      t.integer :category_id

      t.timestamps
    end
  end
end
