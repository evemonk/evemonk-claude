Rails.application.config.esi = ActiveSupport::OrderedOptions.new
Rails.application.config.esi.base_url = ENV.fetch("ESI_BASE_URL", "https://esi.evetech.net/latest")
Rails.application.config.esi.user_agent = ENV.fetch("ESI_USER_AGENT", "EVE-Rails-App/1.0")
Rails.application.config.esi.datasource = ENV.fetch("ESI_DATASOURCE", "tranquility")
Rails.application.config.esi.language = ENV.fetch("ESI_LANGUAGE", "en")
Rails.application.config.esi.timeout = ENV.fetch("ESI_TIMEOUT", 30).to_i
