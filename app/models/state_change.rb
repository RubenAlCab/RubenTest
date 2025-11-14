class StateChange < ApplicationRecord

    belongs_to :state_changeable, polymorphic: true
    belongs_to :user, optional: true


end