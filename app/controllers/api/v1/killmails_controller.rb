module Api
  module V1
    class KillmailsController < BaseController
      def show
        service = Esi::KillmailService.new
        render_esi_response(service.find(params[:id], params[:hash]))
      end
    end
  end
end
