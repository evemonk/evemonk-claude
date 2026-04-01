module Api
  module V1
    class SovereigntyController < BaseController
      def campaigns
        service = Esi::SovereigntyService.new
        render_esi_response(service.campaigns)
      end

      def map
        service = Esi::SovereigntyService.new
        render_esi_response(service.map)
      end

      def structures
        service = Esi::SovereigntyService.new
        render_esi_response(service.structures)
      end
    end
  end
end
