class CreateQuotes < ActiveRecord::Migration[8.0]
  def change
    create_table :quotes do |t|
      t.string :quote_text, null:false
      t.text :comment, null:true
      t.boolean :is_public, null:false,default:true
      t.date :year_publication, null:true
      t.references :user, null: false, foreign_key: true
      t.references :philosopher, null: true, foreign_key: true

      t.timestamps
    end
  end
end
