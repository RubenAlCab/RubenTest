class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name
      t.string :dni
      t.string :email
      t.references :tier
      t.timestamps
    end
  end
end
