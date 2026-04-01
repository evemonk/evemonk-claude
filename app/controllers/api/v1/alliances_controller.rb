module Api
  module V1
    class AlliancesController < BaseController
      def index
        service = Esi::AllianceService.new
        render_esi_response(service.list)
      end

      def show
        service = Esi::AllianceService.new
        render_esi_response(service.find(params[:id]))
      end

      def corporations
        service = Esi::AllianceService.new
        render_esi_response(service.corporations(params[:alliance_id]))
      end

      def icons
        service = Esi::AllianceService.new
        render_esi_response(service.icons(params[:alliance_id]))
      end

      def contacts
        service = Esi::AllianceService.new(access_token: bearer_token)
        render json: service.contacts(params[:alliance_id])
      end

      def contact_labels
        service = Esi::AllianceService.new(access_token: bearer_token)
        render_esi_response(service.contact_labels(params[:alliance_id]))
      end

      private

      def bearer_token
        request.headers["Authorization"]&.delete_prefix("Bearer ")
      end
    end
  end
end
