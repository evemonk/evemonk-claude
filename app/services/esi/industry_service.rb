module Esi
  class IndustryService < BaseService
    def facilities
      client.get("/industry/facilities/")
    end

    def systems
      client.get("/industry/systems/")
    end
  end
end
