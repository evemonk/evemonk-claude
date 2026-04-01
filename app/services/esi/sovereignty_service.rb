module Esi
  class SovereigntyService < BaseService
    def campaigns
      client.get("/sovereignty/campaigns/")
    end

    def map
      client.get("/sovereignty/map/")
    end

    def structures
      client.get("/sovereignty/structures/")
    end
  end
end
