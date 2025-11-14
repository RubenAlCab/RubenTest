class BoatPier < ApplicationRecord
    belongs_to :pier
    belongs_to :employee
end
