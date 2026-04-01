module Api
  module V1
    class UniverseController < BaseController
      def regions
        service = Esi::UniverseService.new
        render_esi_response(service.regions)
      end

      def region
        service = Esi::UniverseService.new
        render_esi_response(service.region(params[:id]))
      end

      def constellations
        service = Esi::UniverseService.new
        render_esi_response(service.constellations)
      end

      def constellation
        service = Esi::UniverseService.new
        render_esi_response(service.constellation(params[:id]))
      end

      def systems
        service = Esi::UniverseService.new
        render_esi_response(service.systems)
      end

      def system
        service = Esi::UniverseService.new
        render_esi_response(service.system(params[:id]))
      end

      def types
        service = Esi::UniverseService.new
        render_esi_response(service.types(page: params[:page] || 1))
      end

      def type
        service = Esi::UniverseService.new
        render_esi_response(service.type(params[:id]))
      end

      def categories
        service = Esi::UniverseService.new
        render_esi_response(service.categories)
      end

      def category
        service = Esi::UniverseService.new
        render_esi_response(service.category(params[:id]))
      end

      def groups
        service = Esi::UniverseService.new
        render_esi_response(service.groups)
      end

      def group
        service = Esi::UniverseService.new
        render_esi_response(service.group(params[:id]))
      end

      def station
        service = Esi::UniverseService.new
        render_esi_response(service.stations(params[:id]))
      end

      def structures
        service = Esi::UniverseService.new
        render_esi_response(service.structures)
      end

      def structure
        service = Esi::UniverseService.new(access_token: bearer_token)
        render_esi_response(service.structure(params[:id]))
      end

      def planet
        service = Esi::UniverseService.new
        render_esi_response(service.planets(params[:id]))
      end

      def moon
        service = Esi::UniverseService.new
        render_esi_response(service.moons(params[:id]))
      end

      def stargate
        service = Esi::UniverseService.new
        render_esi_response(service.stargates(params[:id]))
      end

      def star
        service = Esi::UniverseService.new
        render_esi_response(service.stars(params[:id]))
      end

      def asteroid_belt
        service = Esi::UniverseService.new
        render_esi_response(service.asteroid_belts(params[:id]))
      end

      def ancestries
        service = Esi::UniverseService.new
        render_esi_response(service.ancestries)
      end

      def bloodlines
        service = Esi::UniverseService.new
        render_esi_response(service.bloodlines)
      end

      def factions
        service = Esi::UniverseService.new
        render_esi_response(service.factions)
      end

      def races
        service = Esi::UniverseService.new
        render_esi_response(service.races)
      end

      def ids
        service = Esi::UniverseService.new
        render_esi_response(service.ids(params[:names]))
      end

      def names
        service = Esi::UniverseService.new
        render_esi_response(service.names(params[:ids]))
      end

      def system_jumps
        service = Esi::UniverseService.new
        render_esi_response(service.system_jumps)
      end

      def system_kills
        service = Esi::UniverseService.new
        render_esi_response(service.system_kills)
      end

      private

      def bearer_token
        request.headers["Authorization"]&.delete_prefix("Bearer ")
      end
    end
  end
end
