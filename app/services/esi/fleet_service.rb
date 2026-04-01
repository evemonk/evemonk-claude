module Esi
  class FleetService < BaseService
    def find(fleet_id)
      client.get("/fleets/#{fleet_id}/")
    end

    def update(fleet_id, settings)
      client.put("/fleets/#{fleet_id}/", body: settings)
    end

    def members(fleet_id)
      client.get("/fleets/#{fleet_id}/members/")
    end

    def invite(fleet_id, invitation)
      client.post("/fleets/#{fleet_id}/members/", body: invitation)
    end

    def wings(fleet_id)
      client.get("/fleets/#{fleet_id}/wings/")
    end

    def create_wing(fleet_id)
      client.post("/fleets/#{fleet_id}/wings/")
    end

    def create_squad(fleet_id, wing_id)
      client.post("/fleets/#{fleet_id}/wings/#{wing_id}/squads/")
    end
  end
end
