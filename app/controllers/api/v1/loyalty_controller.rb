module Api
  module V1
    class LoyaltyController < BaseController
      def store_offers
        service = Esi::LoyaltyService.new
        render_esi_response(service.store_offers(params[:corporation_id]))
      end
    end
  end
end
