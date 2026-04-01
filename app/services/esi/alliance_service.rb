module Esi
  class AllianceService < BaseService
    def list
      client.get("/alliances/")
    end

    def find(alliance_id)
      client.get("/alliances/#{alliance_id}/")
    end

    def corporations(alliance_id)
      client.get("/alliances/#{alliance_id}/corporations/")
    end

    def icons(alliance_id)
      client.get("/alliances/#{alliance_id}/icons/")
    end

    def contacts(alliance_id)
      fetch_paginated("/alliances/#{alliance_id}/contacts/")
    end

    def contact_labels(alliance_id)
      client.get("/alliances/#{alliance_id}/contacts/labels/")
    end
  end
end
