module Esi
  class LoyaltyService < BaseService
    def store_offers(corporation_id)
      client.get("/loyalty/stores/#{corporation_id}/offers/")
    end
  end
end
