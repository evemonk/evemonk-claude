module Api
  module V1
    class InsuranceController < BaseController
      def prices
        service = Esi::InsuranceService.new
        render_esi_response(service.prices)
      end
    end
  end
end
