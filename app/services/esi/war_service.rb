module Esi
  class WarService < BaseService
    def list
      client.get("/wars/")
    end

    def find(war_id)
      client.get("/wars/#{war_id}/")
    end

    def killmails(war_id)
      fetch_paginated("/wars/#{war_id}/killmails/")
    end
  end
end
