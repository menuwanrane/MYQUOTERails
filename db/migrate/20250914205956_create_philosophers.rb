class CreatePhilosophers < ActiveRecord::Migration[8.0]
  def change
    create_table :philosophers do |t|
      t.string :fname, null:true
      t.string :lname, null:true
      t.text :sh_biography, null:true
      t.date :b_year, null:true
      t.date :d_year, null:true

      t.timestamps
    end
  end
end
