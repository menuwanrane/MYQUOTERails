class AddDescriptionToQuotes < ActiveRecord::Migration[8.0]
  def change
    add_column :quotes, :description, :text
  end
end
