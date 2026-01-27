class AddPhilosopherToQuotes < ActiveRecord::Migration[8.0]
  def change
    add_column :quotes, :philosopher, :string
  end
end
