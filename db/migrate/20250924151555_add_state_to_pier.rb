class AddStateToPier < ActiveRecord::Migration[8.0]
  def change
    add_column :piers, :state, :integer, null: false, default: 0
  end
end
