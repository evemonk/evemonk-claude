module Esi
  class OpportunityService < BaseService
    def groups
      client.get("/opportunities/groups/")
    end

    def group(group_id)
      client.get("/opportunities/groups/#{group_id}/")
    end

    def tasks
      client.get("/opportunities/tasks/")
    end

    def task(task_id)
      client.get("/opportunities/tasks/#{task_id}/")
    end

    def character_opportunities(character_id)
      client.get("/characters/#{character_id}/opportunities/")
    end
  end
end
