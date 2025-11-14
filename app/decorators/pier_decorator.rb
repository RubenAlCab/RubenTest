class PierDecorator < Draper::Decorator
  delegate_all

  def state_in_spanish
    case object.state
    when "free"
      "Libre"
    when "assigned"
      "Ocupado"
    when "maintenance"
      "En mantenimiento"
    end
  end
end