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
        @pier = Pier.all.order(id: :desc)
    end
    def show
        
        @pier = Pier.find(params[:id]).decorate

    end
end