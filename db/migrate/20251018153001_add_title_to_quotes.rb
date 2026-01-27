class AddTitleToQuotes < ActiveRecord::Migration[8.0]
  def change
    add_column :quotes, :title, :string
  end
end
