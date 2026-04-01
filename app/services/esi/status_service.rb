module Esi
  class StatusService < BaseService
    def server_status
      client.get("/status/")
    end
  end
end
