module Esi
  class ContractService < BaseService
    def public_contracts(region_id)
      fetch_paginated("/contracts/public/#{region_id}/")
    end

    def public_contract_bids(contract_id)
      client.get("/contracts/public/bids/#{contract_id}/")
    end

    def public_contract_items(contract_id)
      client.get("/contracts/public/items/#{contract_id}/")
    end
  end
end
