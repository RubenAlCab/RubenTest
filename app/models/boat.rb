class Boat < ApplicationRecord
    belongs_to :user
    belongs_to :pier
end
