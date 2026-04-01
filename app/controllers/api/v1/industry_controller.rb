module Api
  module V1
    class IndustryController < BaseController
      def facilities
        service = Esi::IndustryService.new
        render_esi_response(service.facilities)
      end

      def systems
        service = Esi::IndustryService.new
        render_esi_response(service.systems)
      end
    end
  end
end
