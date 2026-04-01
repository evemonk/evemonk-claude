module Esi
  class IncursionService < BaseService
    def list
      client.get("/incursions/")
    end
  end
end
