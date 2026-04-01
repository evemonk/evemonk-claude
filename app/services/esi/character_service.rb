module Esi
  class CharacterService < BaseService
    def find(character_id)
      client.get("/characters/#{character_id}/")
    end

    def portrait(character_id)
      client.get("/characters/#{character_id}/portrait/")
    end

    def corporation_history(character_id)
      client.get("/characters/#{character_id}/corporation_history/")
    end

    def affiliation(character_ids)
      client.post("/characters/affiliation/", body: character_ids)
    end

    def agents_research(character_id)
      client.get("/characters/#{character_id}/agents_research/")
    end

    def assets(character_id)
      fetch_paginated("/characters/#{character_id}/assets/")
    end

    def asset_locations(character_id, item_ids)
      client.post("/characters/#{character_id}/assets/locations/", body: item_ids)
    end

    def asset_names(character_id, item_ids)
      client.post("/characters/#{character_id}/assets/names/", body: item_ids)
    end

    def attributes(character_id)
      client.get("/characters/#{character_id}/attributes/")
    end

    def blueprints(character_id)
      fetch_paginated("/characters/#{character_id}/blueprints/")
    end

    def calendar(character_id)
      client.get("/characters/#{character_id}/calendar/")
    end

    def calendar_event(character_id, event_id)
      client.get("/characters/#{character_id}/calendar/#{event_id}/")
    end

    def calendar_event_attendees(character_id, event_id)
      client.get("/characters/#{character_id}/calendar/#{event_id}/attendees/")
    end

    def clones(character_id)
      client.get("/characters/#{character_id}/clones/")
    end

    def contacts(character_id)
      fetch_paginated("/characters/#{character_id}/contacts/")
    end

    def contact_labels(character_id)
      client.get("/characters/#{character_id}/contacts/labels/")
    end

    def add_contacts(character_id, contact_ids:, standing:, label_ids: [])
      client.post("/characters/#{character_id}/contacts/", body: contact_ids, params: { standing: standing, label_ids: label_ids })
    end

    def contracts(character_id)
      fetch_paginated("/characters/#{character_id}/contracts/")
    end

    def contract_bids(character_id, contract_id)
      client.get("/characters/#{character_id}/contracts/#{contract_id}/bids/")
    end

    def contract_items(character_id, contract_id)
      client.get("/characters/#{character_id}/contracts/#{contract_id}/items/")
    end

    def cspa(character_id, characters)
      client.post("/characters/#{character_id}/cspa/", body: characters)
    end

    def fatigue(character_id)
      client.get("/characters/#{character_id}/fatigue/")
    end

    def fittings(character_id)
      client.get("/characters/#{character_id}/fittings/")
    end

    def create_fitting(character_id, fitting)
      client.post("/characters/#{character_id}/fittings/", body: fitting)
    end

    def fleet(character_id)
      client.get("/characters/#{character_id}/fleet/")
    end

    def fw_stats(character_id)
      client.get("/characters/#{character_id}/fw/stats/")
    end

    def implants(character_id)
      client.get("/characters/#{character_id}/implants/")
    end

    def industry_jobs(character_id, include_completed: false)
      client.get("/characters/#{character_id}/industry/jobs/", params: { include_completed: include_completed })
    end

    def killmails(character_id)
      fetch_paginated("/characters/#{character_id}/killmails/recent/")
    end

    def location(character_id)
      client.get("/characters/#{character_id}/location/")
    end

    def loyalty_points(character_id)
      client.get("/characters/#{character_id}/loyalty/points/")
    end

    def mail(character_id)
      client.get("/characters/#{character_id}/mail/")
    end

    def mail_labels(character_id)
      client.get("/characters/#{character_id}/mail/labels/")
    end

    def mail_lists(character_id)
      client.get("/characters/#{character_id}/mail/lists/")
    end

    def send_mail(character_id, mail)
      client.post("/characters/#{character_id}/mail/", body: mail)
    end

    def create_mail_label(character_id, label)
      client.post("/characters/#{character_id}/mail/labels/", body: label)
    end

    def read_mail(character_id, mail_id)
      client.get("/characters/#{character_id}/mail/#{mail_id}/")
    end

    def medals(character_id)
      client.get("/characters/#{character_id}/medals/")
    end

    def mining(character_id)
      fetch_paginated("/characters/#{character_id}/mining/")
    end

    def notifications(character_id)
      client.get("/characters/#{character_id}/notifications/")
    end

    def contact_notifications(character_id)
      client.get("/characters/#{character_id}/notifications/contacts/")
    end

    def online(character_id)
      client.get("/characters/#{character_id}/online/")
    end

    def orders(character_id)
      fetch_paginated("/characters/#{character_id}/orders/")
    end

    def order_history(character_id)
      fetch_paginated("/characters/#{character_id}/orders/history/")
    end

    def planets(character_id)
      client.get("/characters/#{character_id}/planets/")
    end

    def planet(character_id, planet_id)
      client.get("/characters/#{character_id}/planets/#{planet_id}/")
    end

    def roles(character_id)
      client.get("/characters/#{character_id}/roles/")
    end

    def search(character_id, search:, categories:, strict: false)
      client.get("/characters/#{character_id}/search/", params: { search: search, categories: categories, strict: strict })
    end

    def ship(character_id)
      client.get("/characters/#{character_id}/ship/")
    end

    def skills(character_id)
      client.get("/characters/#{character_id}/skills/")
    end

    def skillqueue(character_id)
      client.get("/characters/#{character_id}/skillqueue/")
    end

    def standings(character_id)
      client.get("/characters/#{character_id}/standings/")
    end

    def titles(character_id)
      client.get("/characters/#{character_id}/titles/")
    end

    def wallet(character_id)
      client.get("/characters/#{character_id}/wallet/")
    end

    def wallet_journal(character_id)
      fetch_paginated("/characters/#{character_id}/wallet/journal/")
    end

    def wallet_transactions(character_id)
      client.get("/characters/#{character_id}/wallet/transactions/")
    end
  end
end
