class AddInstructionsToQuotes < ActiveRecord::Migration[8.0]
  def change
    add_column :quotes, :instructions, :text
  end
end
