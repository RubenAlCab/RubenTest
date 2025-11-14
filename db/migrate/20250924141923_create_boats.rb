class CreateBoats < ActiveRecord::Migration[8.0]
  def change
    create_table :boats do |t|
      t.string :imo_number
      t.references :user
      t.references :pier
      t.timestamps
    end
  end
end
