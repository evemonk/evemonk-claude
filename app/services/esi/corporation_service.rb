module Esi
  class CorporationService < BaseService
    def find(corporation_id)
      client.get("/corporations/#{corporation_id}/")
    end

    def alliance_history(corporation_id)
      client.get("/corporations/#{corporation_id}/alliancehistory/")
    end

    def assets(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/assets/")
    end

    def asset_locations(corporation_id, item_ids)
      client.post("/corporations/#{corporation_id}/assets/locations/", body: item_ids)
    end

    def asset_names(corporation_id, item_ids)
      client.post("/corporations/#{corporation_id}/assets/names/", body: item_ids)
    end

    def blueprints(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/blueprints/")
    end

    def contacts(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/contacts/")
    end

    def contact_labels(corporation_id)
      client.get("/corporations/#{corporation_id}/contacts/labels/")
    end

    def contracts(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/contracts/")
    end

    def contract_bids(corporation_id, contract_id)
      client.get("/corporations/#{corporation_id}/contracts/#{contract_id}/bids/")
    end

    def contract_items(corporation_id, contract_id)
      client.get("/corporations/#{corporation_id}/contracts/#{contract_id}/items/")
    end

    def divisions(corporation_id)
      client.get("/corporations/#{corporation_id}/divisions/")
    end

    def facilities(corporation_id)
      client.get("/corporations/#{corporation_id}/facilities/")
    end

    def fw_stats(corporation_id)
      client.get("/corporations/#{corporation_id}/fw/stats/")
    end

    def icons(corporation_id)
      client.get("/corporations/#{corporation_id}/icons/")
    end

    def industry_jobs(corporation_id, include_completed: false)
      client.get("/corporations/#{corporation_id}/industry/jobs/", params: { include_completed: include_completed })
    end

    def killmails(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/killmails/recent/")
    end

    def medals(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/medals/")
    end

    def medal_issued(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/medals/issued/")
    end

    def members(corporation_id)
      client.get("/corporations/#{corporation_id}/members/")
    end

    def member_limit(corporation_id)
      client.get("/corporations/#{corporation_id}/members/limit/")
    end

    def member_titles(corporation_id)
      client.get("/corporations/#{corporation_id}/members/titles/")
    end

    def membertracking(corporation_id)
      client.get("/corporations/#{corporation_id}/membertracking/")
    end

    def mining_extractions(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/mining/extractions/")
    end

    def mining_observers(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/mining/observers/")
    end

    def mining_observer(corporation_id, observer_id)
      fetch_paginated("/corporations/#{corporation_id}/mining/observers/#{observer_id}/")
    end

    def orders(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/orders/")
    end

    def order_history(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/orders/history/")
    end

    def roles(corporation_id)
      client.get("/corporations/#{corporation_id}/roles/")
    end

    def role_history(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/roles/history/")
    end

    def shareholders(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/shareholders/")
    end

    def standings(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/standings/")
    end

    def starbases(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/starbases/")
    end

    def starbase(corporation_id, starbase_id, system_id:)
      client.get("/corporations/#{corporation_id}/starbases/#{starbase_id}/", params: { system_id: system_id })
    end

    def structures(corporation_id)
      fetch_paginated("/corporations/#{corporation_id}/structures/")
    end

    def titles(corporation_id)
      client.get("/corporations/#{corporation_id}/titles/")
    end

    def wallet(corporation_id)
      client.get("/corporations/#{corporation_id}/wallets/")
    end

    def wallet_journal(corporation_id, division)
      fetch_paginated("/corporations/#{corporation_id}/wallets/#{division}/journal/")
    end

    def wallet_transactions(corporation_id, division)
      client.get("/corporations/#{corporation_id}/wallets/#{division}/transactions/")
    end

    def npc_corps
      client.get("/corporations/npccorps/")
    end
  end
end
