class Employee < ApplicationRecord
    has_many :boat_piers
    has_many :piers, through: :boat_piers
end
