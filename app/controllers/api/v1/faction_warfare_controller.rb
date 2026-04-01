module Api
  module V1
    class FactionWarfareController < BaseController
      def wars
        service = Esi::FactionWarfareService.new
        render_esi_response(service.wars)
      end

      def stats
        service = Esi::FactionWarfareService.new
        render_esi_response(service.stats)
      end

      def systems
        service = Esi::FactionWarfareService.new
        render_esi_response(service.systems)
      end

      def leaderboards
        service = Esi::FactionWarfareService.new
        render_esi_response(service.leaderboards)
      end

      def leaderboards_characters
        service = Esi::FactionWarfareService.new
        render_esi_response(service.leaderboards_characters)
      end

      def leaderboards_corporations
        service = Esi::FactionWarfareService.new
        render_esi_response(service.leaderboards_corporations)
      end
    end
  end
end
