module Esi
  class KillmailService < BaseService
    def find(killmail_id, killmail_hash)
      client.get("/killmails/#{killmail_id}/#{killmail_hash}/")
    end
  end
end
