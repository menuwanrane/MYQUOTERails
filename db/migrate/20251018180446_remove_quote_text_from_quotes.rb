class RemoveQuoteTextFromQuotes < ActiveRecord::Migration[8.0]
  def change
    remove_column :quotes, :quote_text, :string
  end
end
