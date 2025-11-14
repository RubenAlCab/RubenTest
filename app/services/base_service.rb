class BaseService
    def self.execute(*args, **kwargs, &block)
        new(*args, **kwargs, &block).execute
    end

    def execute
        result = service_execute
        result
    end

    def service_execute
        raise 'Must be implemented bu subclasses'
    end
end