module Esi
  class InsuranceService < BaseService
    def prices
      client.get("/insurance/prices/")
    end
  end
end
