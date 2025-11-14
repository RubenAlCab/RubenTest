class CreateBoatPiers < ActiveRecord::Migration[8.0]
  def change
    create_table :boat_piers do |t|
      t.timestamps
      t.references :pier
      t.references :employee
    end
  end
end
