module Api
  module V1
    class WarsController < BaseController
      def index
        service = Esi::WarService.new
        render_esi_response(service.list)
      end

      def show
        service = Esi::WarService.new
        render_esi_response(service.find(params[:id]))
      end

      def killmails
        service = Esi::WarService.new
        render json: service.killmails(params[:war_id])
      end
    end
  end
end
