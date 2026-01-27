class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :fname, null:false
      t.string :lname, null:false
      t.string :password_digest, null:false
      t.string :status, null:false
      t.string :email, unique:true,null:false
      t.boolean :isadmin, default:false
      t.timestamps
    end
  end
end
