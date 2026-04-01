Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      # Status
      get "status", to: "status#index"

      # Alliances
      resources :alliances, only: [:index, :show] do
        member do
          get :corporations
          get :icons
          get :contacts
          get "contacts/labels", to: "alliances#contact_labels"
        end
      end

      # Characters
      resources :characters, only: [:show] do
        collection do
          post :affiliation
        end
        member do
          get :portrait
          get :corporation_history
          get :assets
          get :attributes
          get :blueprints
          get :calendar
          get :clones
          get :contacts
          get "contacts/labels", to: "characters#contact_labels"
          get :contracts
          get :fatigue
          get :fittings
          post :fittings, to: "characters#create_fitting"
          get :fleet
          get "fw/stats", to: "characters#fw_stats"
          get :implants
          get "industry/jobs", to: "characters#industry_jobs"
          get "killmails/recent", to: "characters#killmails"
          get :location
          get "loyalty/points", to: "characters#loyalty_points"
          get :mail
          get "mail/labels", to: "characters#mail_labels"
          post :mail, to: "characters#send_mail"
          get :medals
          get :mining
          get :notifications
          get "notifications/contacts", to: "characters#contact_notifications"
          get :online
          get :orders
          get "orders/history", to: "characters#order_history"
          get :planets
          get :roles
          get :search
          get :ship
          get :skills
          get :skillqueue
          get :standings
          get :titles
          get :wallet
          get "wallet/journal", to: "characters#wallet_journal"
          get "wallet/transactions", to: "characters#wallet_transactions"
        end
      end
      get "characters/:character_id/calendar/:event_id", to: "characters#calendar_event"
      get "characters/:character_id/contracts/:contract_id/bids", to: "characters#contract_bids"
      get "characters/:character_id/contracts/:contract_id/items", to: "characters#contract_items"
      get "characters/:character_id/mail/:mail_id", to: "characters#read_mail"
      get "characters/:character_id/planets/:planet_id", to: "characters#planet"

      # Corporations
      resources :corporations, only: [:show] do
        collection do
          get :npc_corps
        end
        member do
          get :alliance_history
          get :icons
          get :members
          get "members/titles", to: "corporations#member_titles"
          get :assets
          get :blueprints
          get :contacts
          get "contacts/labels", to: "corporations#contact_labels"
          get :contracts
          get :divisions
          get :facilities
          get "fw/stats", to: "corporations#fw_stats"
          get "industry/jobs", to: "corporations#industry_jobs"
          get "killmails/recent", to: "corporations#killmails"
          get :medals
          get "mining/extractions", to: "corporations#mining_extractions"
          get "mining/observers", to: "corporations#mining_observers"
          get :orders
          get "orders/history", to: "corporations#order_history"
          get :roles
          get :shareholders
          get :standings
          get :starbases
          get :structures
          get :titles
          get :wallets
        end
      end

      # Contracts (public)
      get "contracts/public/:region_id", to: "contracts#public_region"
      get "contracts/public/:contract_id/bids", to: "contracts#public_bids"
      get "contracts/public/:contract_id/items", to: "contracts#public_items"

      # Markets
      get "markets/prices", to: "markets#prices"
      get "markets/groups", to: "markets#groups"
      get "markets/groups/:id", to: "markets#group"
      get "markets/:region_id/orders", to: "markets#orders"
      get "markets/:region_id/history", to: "markets#history"
      get "markets/:region_id/types", to: "markets#types"

      # Universe
      get "universe/regions", to: "universe#regions"
      get "universe/regions/:id", to: "universe#region"
      get "universe/constellations", to: "universe#constellations"
      get "universe/constellations/:id", to: "universe#constellation"
      get "universe/systems", to: "universe#systems"
      get "universe/systems/:id", to: "universe#system"
      get "universe/types", to: "universe#types"
      get "universe/types/:id", to: "universe#type"
      get "universe/categories", to: "universe#categories"
      get "universe/categories/:id", to: "universe#category"
      get "universe/groups", to: "universe#groups"
      get "universe/groups/:id", to: "universe#group"
      get "universe/stations/:id", to: "universe#station"
      get "universe/structures", to: "universe#structures"
      get "universe/structures/:id", to: "universe#structure"
      get "universe/planets/:id", to: "universe#planet"
      get "universe/moons/:id", to: "universe#moon"
      get "universe/stargates/:id", to: "universe#stargate"
      get "universe/stars/:id", to: "universe#star"
      get "universe/asteroid_belts/:id", to: "universe#asteroid_belt"
      get "universe/ancestries", to: "universe#ancestries"
      get "universe/bloodlines", to: "universe#bloodlines"
      get "universe/factions", to: "universe#factions"
      get "universe/races", to: "universe#races"
      get "universe/system_jumps", to: "universe#system_jumps"
      get "universe/system_kills", to: "universe#system_kills"
      post "universe/ids", to: "universe#ids"
      post "universe/names", to: "universe#names"

      # Search
      get "search", to: "search#index"

      # Killmails
      get "killmails/:id/:hash", to: "killmails#show"

      # Industry
      get "industry/facilities", to: "industry#facilities"
      get "industry/systems", to: "industry#systems"

      # Sovereignty
      get "sovereignty/campaigns", to: "sovereignty#campaigns"
      get "sovereignty/map", to: "sovereignty#map"
      get "sovereignty/structures", to: "sovereignty#structures"

      # Dogma
      get "dogma/attributes", to: "dogma#attributes"
      get "dogma/attributes/:id", to: "dogma#attribute"
      get "dogma/effects", to: "dogma#effects"
      get "dogma/effects/:id", to: "dogma#effect"
      get "dogma/dynamic/items/:type_id/:item_id", to: "dogma#dynamic_item"

      # Incursions
      get "incursions", to: "incursions#index"

      # Insurance
      get "insurance/prices", to: "insurance#prices"

      # Fleets
      resources :fleets, only: [:show] do
        member do
          get :members
          get :wings
        end
      end

      # Faction Warfare
      get "fw/wars", to: "faction_warfare#wars"
      get "fw/stats", to: "faction_warfare#stats"
      get "fw/systems", to: "faction_warfare#systems"
      get "fw/leaderboards", to: "faction_warfare#leaderboards"
      get "fw/leaderboards/characters", to: "faction_warfare#leaderboards_characters"
      get "fw/leaderboards/corporations", to: "faction_warfare#leaderboards_corporations"

      # Routes
      get "route/:origin/:destination", to: "routes#show"

      # Wars
      resources :wars, only: [:index, :show] do
        member do
          get :killmails
        end
      end

      # Loyalty
      get "loyalty/stores/:corporation_id/offers", to: "loyalty#store_offers"

      # Opportunities
      get "opportunities/groups", to: "opportunities#groups"
      get "opportunities/groups/:id", to: "opportunities#group"
      get "opportunities/tasks", to: "opportunities#tasks"
      get "opportunities/tasks/:id", to: "opportunities#task"
    end
  end
end
