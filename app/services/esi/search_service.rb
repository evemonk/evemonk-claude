module Esi
  class SearchService < BaseService
    CATEGORIES = %w[
      agent alliance character constellation corporation faction
      inventory_type region solar_system station structure
    ].freeze

    def search(search:, categories:, strict: false)
      client.get("/search/", params: {
        search: search,
        categories: Array(categories).join(","),
        strict: strict
      })
    end
  end
end
