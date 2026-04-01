module Api
  module V1
    class FleetsController < BaseController
      def show
        service = authenticated_service
        render_esi_response(service.find(params[:id]))
      end

      def members
        service = authenticated_service
        render_esi_response(service.members(params[:fleet_id]))
      end

      def wings
        service = authenticated_service
        render_esi_response(service.wings(params[:fleet_id]))
      end

      private

      def authenticated_service
        Esi::FleetService.new(access_token: request.headers["Authorization"]&.delete_prefix("Bearer "))
      end
    end
  end
end
