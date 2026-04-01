module Api
  module V1
    class CharactersController < BaseController
      def show
        service = Esi::CharacterService.new
        render_esi_response(service.find(params[:id]))
      end

      def portrait
        service = Esi::CharacterService.new
        render_esi_response(service.portrait(params[:character_id]))
      end

      def corporation_history
        service = Esi::CharacterService.new
        render_esi_response(service.corporation_history(params[:character_id]))
      end

      def affiliation
        service = Esi::CharacterService.new
        render_esi_response(service.affiliation(params[:character_ids]))
      end

      def assets
        service = authenticated_service
        render json: service.assets(params[:character_id])
      end

      def attributes
        service = authenticated_service
        render_esi_response(service.attributes(params[:character_id]))
      end

      def blueprints
        service = authenticated_service
        render json: service.blueprints(params[:character_id])
      end

      def calendar
        service = authenticated_service
        render_esi_response(service.calendar(params[:character_id]))
      end

      def calendar_event
        service = authenticated_service
        render_esi_response(service.calendar_event(params[:character_id], params[:event_id]))
      end

      def clones
        service = authenticated_service
        render_esi_response(service.clones(params[:character_id]))
      end

      def contacts
        service = authenticated_service
        render json: service.contacts(params[:character_id])
      end

      def contact_labels
        service = authenticated_service
        render_esi_response(service.contact_labels(params[:character_id]))
      end

      def contracts
        service = authenticated_service
        render json: service.contracts(params[:character_id])
      end

      def contract_bids
        service = authenticated_service
        render_esi_response(service.contract_bids(params[:character_id], params[:contract_id]))
      end

      def contract_items
        service = authenticated_service
        render_esi_response(service.contract_items(params[:character_id], params[:contract_id]))
      end

      def fatigue
        service = authenticated_service
        render_esi_response(service.fatigue(params[:character_id]))
      end

      def fittings
        service = authenticated_service
        render_esi_response(service.fittings(params[:character_id]))
      end

      def create_fitting
        service = authenticated_service
        render_esi_response(service.create_fitting(params[:character_id], fitting_params))
      end

      def fleet
        service = authenticated_service
        render_esi_response(service.fleet(params[:character_id]))
      end

      def fw_stats
        service = authenticated_service
        render_esi_response(service.fw_stats(params[:character_id]))
      end

      def implants
        service = authenticated_service
        render_esi_response(service.implants(params[:character_id]))
      end

      def industry_jobs
        service = authenticated_service
        render_esi_response(service.industry_jobs(params[:character_id]))
      end

      def killmails
        service = authenticated_service
        render json: service.killmails(params[:character_id])
      end

      def location
        service = authenticated_service
        render_esi_response(service.location(params[:character_id]))
      end

      def loyalty_points
        service = authenticated_service
        render_esi_response(service.loyalty_points(params[:character_id]))
      end

      def mail
        service = authenticated_service
        render_esi_response(service.mail(params[:character_id]))
      end

      def mail_labels
        service = authenticated_service
        render_esi_response(service.mail_labels(params[:character_id]))
      end

      def send_mail
        service = authenticated_service
        render_esi_response(service.send_mail(params[:character_id], mail_params))
      end

      def read_mail
        service = authenticated_service
        render_esi_response(service.read_mail(params[:character_id], params[:mail_id]))
      end

      def medals
        service = authenticated_service
        render_esi_response(service.medals(params[:character_id]))
      end

      def mining
        service = authenticated_service
        render json: service.mining(params[:character_id])
      end

      def notifications
        service = authenticated_service
        render_esi_response(service.notifications(params[:character_id]))
      end

      def contact_notifications
        service = authenticated_service
        render_esi_response(service.contact_notifications(params[:character_id]))
      end

      def online
        service = authenticated_service
        render_esi_response(service.online(params[:character_id]))
      end

      def orders
        service = authenticated_service
        render json: service.orders(params[:character_id])
      end

      def order_history
        service = authenticated_service
        render json: service.order_history(params[:character_id])
      end

      def planets
        service = authenticated_service
        render_esi_response(service.planets(params[:character_id]))
      end

      def planet
        service = authenticated_service
        render_esi_response(service.planet(params[:character_id], params[:planet_id]))
      end

      def roles
        service = authenticated_service
        render_esi_response(service.roles(params[:character_id]))
      end

      def search
        service = authenticated_service
        render_esi_response(service.search(params[:character_id], search: params[:search], categories: params[:categories]))
      end

      def ship
        service = authenticated_service
        render_esi_response(service.ship(params[:character_id]))
      end

      def skills
        service = authenticated_service
        render_esi_response(service.skills(params[:character_id]))
      end

      def skillqueue
        service = authenticated_service
        render_esi_response(service.skillqueue(params[:character_id]))
      end

      def standings
        service = authenticated_service
        render_esi_response(service.standings(params[:character_id]))
      end

      def titles
        service = authenticated_service
        render_esi_response(service.titles(params[:character_id]))
      end

      def wallet
        service = authenticated_service
        render_esi_response(service.wallet(params[:character_id]))
      end

      def wallet_journal
        service = authenticated_service
        render json: service.wallet_journal(params[:character_id])
      end

      def wallet_transactions
        service = authenticated_service
        render_esi_response(service.wallet_transactions(params[:character_id]))
      end

      private

      def authenticated_service
        Esi::CharacterService.new(access_token: bearer_token)
      end

      def bearer_token
        request.headers["Authorization"]&.delete_prefix("Bearer ")
      end

      def fitting_params
        params.permit(:name, :description, :ship_type_id, items: [:type_id, :flag, :quantity]).to_h
      end

      def mail_params
        params.permit(:subject, :body, recipients: [:recipient_id, :recipient_type]).to_h
      end
    end
  end
end
