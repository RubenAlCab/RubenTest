class User < ApplicationRecord
    belongs_to :tier
    has_many :boats
    validates :name, :dni, :email, presence: True
end
