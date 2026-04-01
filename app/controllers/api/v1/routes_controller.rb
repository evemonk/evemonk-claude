module Api
  module V1
    class RoutesController < BaseController
      def show
        service = Esi::RouteService.new
        render_esi_response(service.find(params[:origin], params[:destination], flag: params[:flag] || "shortest"))
      end
    end
  end
end
