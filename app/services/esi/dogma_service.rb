module Esi
  class DogmaService < BaseService
    def attributes
      client.get("/dogma/attributes/")
    end

    def attribute(attribute_id)
      client.get("/dogma/attributes/#{attribute_id}/")
    end

    def effects
      client.get("/dogma/effects/")
    end

    def effect(effect_id)
      client.get("/dogma/effects/#{effect_id}/")
    end

    def dynamic_item(type_id, item_id)
      client.get("/dogma/dynamic/items/#{type_id}/#{item_id}/")
    end
  end
end
