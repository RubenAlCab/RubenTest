class CreatePiers < ActiveRecord::Migration[8.0]
  def change
    create_table :piers do |t|
      t.integer :pier_number
      t.string :state, default: "free"
      t.timestamps
    end
  end
end
