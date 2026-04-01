module Api
  module V1
    class DogmaController < BaseController
      def attributes
        service = Esi::DogmaService.new
        render_esi_response(service.attributes)
      end

      def attribute
        service = Esi::DogmaService.new
        render_esi_response(service.attribute(params[:id]))
      end

      def effects
        service = Esi::DogmaService.new
        render_esi_response(service.effects)
      end

      def effect
        service = Esi::DogmaService.new
        render_esi_response(service.effect(params[:id]))
      end

      def dynamic_item
        service = Esi::DogmaService.new
        render_esi_response(service.dynamic_item(params[:type_id], params[:item_id]))
      end
    end
  end
end
