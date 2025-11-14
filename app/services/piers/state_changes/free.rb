module Piers
    module StateChanges
        class Free < BaseService
            def initialize(pier:, user:)
                @pier = pier
                @user = user
            end

            def execute
                Pier.transaction do

                    @pier.free!
                    StateChanges::Create.execute(
                        object: @pier,
                        state_change_event: 'free',
                        user: @user
                    )
                    @pier
                end
            end
        end

    end
end