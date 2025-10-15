class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :uid, null: false
      t.string :pass_digest  
      t.timestamps
    end
  end
end
