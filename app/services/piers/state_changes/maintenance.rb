module Piers
    module StateChanges
        class Maintenance < BaseService
            def initialize(pier:, user:)
                @pier = pier
                @user = user
            end

            def execute
                Pier.transaction do

                    @pier.maintenance!
                    StateChanges::Create.execute(
                        object: @pier,
                        state_change_event: 'maintenance',
                        user: @user
                    )
                    @pier
                end
            end
        end

    end
end