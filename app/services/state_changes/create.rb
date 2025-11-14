module StateChanges
    class Create < BaseService
        def initialize(object:, state_change_event:, user:)
            @object = object
            @state_change_event = state_change_event
            @user = user
        end

        def execute
            StateChange.create(
                state_changeable: @object,
                state_change_event: @state_change_event
                user: @user
            )
        end
    end

end 