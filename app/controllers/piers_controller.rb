class PiersController < ApplicationController
    
    # Maquina de estados

    def assigned
        pier = Pier.find(params[:id])
        authorize pier
        @pier = ::Piers::Assigned.execute(pier: pier, user: current_user)
        redirect_to pier_path(@pier)
    end

    def free
        pier = Pier.find(params[:id])
        authorize pier
        @pier = ::Piers::Free.execute(pier: pier, user: current_user)
        redirect_to pier_path(@pier)
    end

    def maintenance
        pier = Pier.find(params[:id])
        authorize pier
        @pier = ::Piers::Maintenance.execute(pier: pier, user: current_user)
        redirect_to pier_path(@pier)
    end

    def index
        @piers = Pier.all.order(id: :desc)
    end
    def show
        
        #@piers = Pier.find(params[:id]).decorate
        # Cambiar a singular
        pier = Pier.find(params[:id])
        @pier = ::Decorators::PierDecorator.decorate(pier)
    end
end