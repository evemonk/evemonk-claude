module Esi
  class FactionWarfareService < BaseService
    def wars
      client.get("/fw/wars/")
    end

    def stats
      client.get("/fw/stats/")
    end

    def systems
      client.get("/fw/systems/")
    end

    def leaderboards
      client.get("/fw/leaderboards/")
    end

    def leaderboards_characters
      client.get("/fw/leaderboards/characters/")
    end

    def leaderboards_corporations
      client.get("/fw/leaderboards/corporations/")
    end
  end
end
