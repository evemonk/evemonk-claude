module Api
  module V1
    class IncursionsController < BaseController
      def index
        service = Esi::IncursionService.new
        render_esi_response(service.list)
      end
    end
  end
end
