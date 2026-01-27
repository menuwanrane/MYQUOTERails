class ChangeYearFieldsToInteger < ActiveRecord::Migration[8.0]
  def change
    change_column :quotes, :year_publication, :integer
    change_column :philosophers, :b_year, :integer
    change_column :philosophers, :d_year, :integer
  end
end
