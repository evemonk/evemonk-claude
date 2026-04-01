module Esi
  class UniverseService < BaseService
    def regions
      client.get("/universe/regions/")
    end

    def region(region_id)
      client.get("/universe/regions/#{region_id}/")
    end

    def constellations
      client.get("/universe/constellations/")
    end

    def constellation(constellation_id)
      client.get("/universe/constellations/#{constellation_id}/")
    end

    def systems
      client.get("/universe/systems/")
    end

    def system(system_id)
      client.get("/universe/systems/#{system_id}/")
    end

    def types(page: 1)
      client.get("/universe/types/", params: { page: page })
    end

    def type(type_id)
      client.get("/universe/types/#{type_id}/")
    end

    def categories
      client.get("/universe/categories/")
    end

    def category(category_id)
      client.get("/universe/categories/#{category_id}/")
    end

    def groups
      client.get("/universe/groups/")
    end

    def group(group_id)
      client.get("/universe/groups/#{group_id}/")
    end

    def stations(station_id)
      client.get("/universe/stations/#{station_id}/")
    end

    def structures
      client.get("/universe/structures/")
    end

    def structure(structure_id)
      client.get("/universe/structures/#{structure_id}/")
    end

    def planets(planet_id)
      client.get("/universe/planets/#{planet_id}/")
    end

    def moons(moon_id)
      client.get("/universe/moons/#{moon_id}/")
    end

    def stargates(stargate_id)
      client.get("/universe/stargates/#{stargate_id}/")
    end

    def stars(star_id)
      client.get("/universe/stars/#{star_id}/")
    end

    def asteroid_belts(asteroid_belt_id)
      client.get("/universe/asteroid_belts/#{asteroid_belt_id}/")
    end

    def ancestries
      client.get("/universe/ancestries/")
    end

    def bloodlines
      client.get("/universe/bloodlines/")
    end

    def factions
      client.get("/universe/factions/")
    end

    def races
      client.get("/universe/races/")
    end

    def graphics
      client.get("/universe/graphics/")
    end

    def graphic(graphic_id)
      client.get("/universe/graphics/#{graphic_id}/")
    end

    def ids(names)
      client.post("/universe/ids/", body: names)
    end

    def names(ids)
      client.post("/universe/names/", body: ids)
    end

    def system_jumps
      client.get("/universe/system_jumps/")
    end

    def system_kills
      client.get("/universe/system_kills/")
    end
  end
end
