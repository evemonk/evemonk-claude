module Esi
  class MarketService < BaseService
    def prices
      client.get("/markets/prices/")
    end

    def orders(region_id, type_id: nil, order_type: "all")
      params = { order_type: order_type }
      params[:type_id] = type_id if type_id
      fetch_paginated("/markets/#{region_id}/orders/", params: params)
    end

    def history(region_id, type_id)
      client.get("/markets/#{region_id}/history/", params: { type_id: type_id })
    end

    def types(region_id)
      fetch_paginated("/markets/#{region_id}/types/")
    end

    def groups
      client.get("/markets/groups/")
    end

    def group(market_group_id)
      client.get("/markets/groups/#{market_group_id}/")
    end

    def structures(structure_id)
      fetch_paginated("/markets/structures/#{structure_id}/")
    end
  end
end
