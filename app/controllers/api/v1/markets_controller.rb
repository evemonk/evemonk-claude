module Api
  module V1
    class MarketsController < BaseController
      def prices
        service = Esi::MarketService.new
        render_esi_response(service.prices)
      end

      def orders
        service = Esi::MarketService.new
        render json: service.orders(params[:region_id], type_id: params[:type_id], order_type: params[:order_type] || "all")
      end

      def history
        service = Esi::MarketService.new
        render_esi_response(service.history(params[:region_id], params[:type_id]))
      end

      def types
        service = Esi::MarketService.new
        render json: service.types(params[:region_id])
      end

      def groups
        service = Esi::MarketService.new
        render_esi_response(service.groups)
      end

      def group
        service = Esi::MarketService.new
        render_esi_response(service.group(params[:id]))
      end
    end
  end
end
