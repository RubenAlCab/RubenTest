class CreateTiers < ActiveRecord::Migration[8.0]
  def change
    create_table :tiers do |t|
      t.string :nombre
      t.timestamps
    end
  end
end
