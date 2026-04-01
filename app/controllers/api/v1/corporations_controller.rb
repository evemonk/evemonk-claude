module Api
  module V1
    class CorporationsController < BaseController
      def show
        service = Esi::CorporationService.new
        render_esi_response(service.find(params[:id]))
      end

      def alliance_history
        service = Esi::CorporationService.new
        render_esi_response(service.alliance_history(params[:corporation_id]))
      end

      def icons
        service = Esi::CorporationService.new
        render_esi_response(service.icons(params[:corporation_id]))
      end

      def members
        service = authenticated_service
        render_esi_response(service.members(params[:corporation_id]))
      end

      def member_titles
        service = authenticated_service
        render_esi_response(service.member_titles(params[:corporation_id]))
      end

      def assets
        service = authenticated_service
        render json: service.assets(params[:corporation_id])
      end

      def blueprints
        service = authenticated_service
        render json: service.blueprints(params[:corporation_id])
      end

      def contacts
        service = authenticated_service
        render json: service.contacts(params[:corporation_id])
      end

      def contact_labels
        service = authenticated_service
        render_esi_response(service.contact_labels(params[:corporation_id]))
      end

      def contracts
        service = authenticated_service
        render json: service.contracts(params[:corporation_id])
      end

      def divisions
        service = authenticated_service
        render_esi_response(service.divisions(params[:corporation_id]))
      end

      def facilities
        service = authenticated_service
        render_esi_response(service.facilities(params[:corporation_id]))
      end

      def fw_stats
        service = authenticated_service
        render_esi_response(service.fw_stats(params[:corporation_id]))
      end

      def industry_jobs
        service = authenticated_service
        render_esi_response(service.industry_jobs(params[:corporation_id]))
      end

      def killmails
        service = authenticated_service
        render json: service.killmails(params[:corporation_id])
      end

      def medals
        service = authenticated_service
        render json: service.medals(params[:corporation_id])
      end

      def mining_extractions
        service = authenticated_service
        render json: service.mining_extractions(params[:corporation_id])
      end

      def mining_observers
        service = authenticated_service
        render json: service.mining_observers(params[:corporation_id])
      end

      def orders
        service = authenticated_service
        render json: service.orders(params[:corporation_id])
      end

      def order_history
        service = authenticated_service
        render json: service.order_history(params[:corporation_id])
      end

      def roles
        service = authenticated_service
        render_esi_response(service.roles(params[:corporation_id]))
      end

      def shareholders
        service = authenticated_service
        render json: service.shareholders(params[:corporation_id])
      end

      def standings
        service = authenticated_service
        render json: service.standings(params[:corporation_id])
      end

      def starbases
        service = authenticated_service
        render json: service.starbases(params[:corporation_id])
      end

      def structures
        service = authenticated_service
        render json: service.structures(params[:corporation_id])
      end

      def titles
        service = authenticated_service
        render_esi_response(service.titles(params[:corporation_id]))
      end

      def wallets
        service = authenticated_service
        render_esi_response(service.wallet(params[:corporation_id]))
      end

      def npc_corps
        service = Esi::CorporationService.new
        render_esi_response(service.npc_corps)
      end

      private

      def authenticated_service
        Esi::CorporationService.new(access_token: bearer_token)
      end

      def bearer_token
        request.headers["Authorization"]&.delete_prefix("Bearer ")
      end
    end
  end
end
