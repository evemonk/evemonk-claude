module Api
  module V1
    class StatusController < BaseController
      def index
        service = Esi::StatusService.new
        render_esi_response(service.server_status)
      end
    end
  end
end
