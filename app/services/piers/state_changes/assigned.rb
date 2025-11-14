module Piers
    module StateChanges
        class Assigned < BaseService
            def initialize(pier:, user:)
                @pier = pier
                @user = user
            end

            def execute
                Pier.transaction do

                    @pier.assigned!
                    StateChanges::Create.execute(
                        object: @pier,
                        state_change_event: 'assigned',
                        user: @user
                    )
                    @pier
                end
            end
        end

    end
end