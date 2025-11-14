class Pier < ApplicationRecord
    
    include AASM

    has_many :boats
    has_many :boat_piers
    has_many :employees, through: :boat_piers

    enum :state,{
        free:0,
        assigned:1,
        maintenance:2
    },default: :free

    aasm column: :state do
        state :free, initial: true
        state :assigned
        state :maintenance

        event :assigned do
            transitions from: [:free, :maintenance], to: :assigned
        end

        event :maintenance do
            transitions from: [:assigned, :free], to: :maintenance
        end

        event :free do
            transitions from: [:assigned, :maintenance], to: :free
        end
    end
    

end
