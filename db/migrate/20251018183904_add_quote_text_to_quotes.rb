class AddQuoteTextToQuotes < ActiveRecord::Migration[8.0]
  def change
    add_column :quotes, :quote_text, :string
  end
end
