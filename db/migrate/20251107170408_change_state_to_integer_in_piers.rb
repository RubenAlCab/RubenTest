class ChangeStateToIntegerInPiers < ActiveRecord::Migration[8.0]
  def up
    # Convertir los estados existentes ("free", "reserved", "maintenance") a números
    Pier.where(state: "free").update_all(state: 0)
    Pier.where(state: "assigned").update_all(state: 1)
    Pier.where(state: "maintenance").update_all(state: 2)

    # Cambiar tipo de columna a integer
    change_column :piers, :state, :integer, default: 0, null: false
  end

  def down
    change_column :piers, :state, :string, default: "free"
  end
end
