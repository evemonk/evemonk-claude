module Api
  module V1
    class ContractsController < BaseController
      def public_region
        service = Esi::ContractService.new
        render json: service.public_contracts(params[:region_id])
      end

      def public_bids
        service = Esi::ContractService.new
        render_esi_response(service.public_contract_bids(params[:contract_id]))
      end

      def public_items
        service = Esi::ContractService.new
        render_esi_response(service.public_contract_items(params[:contract_id]))
      end
    end
  end
end
