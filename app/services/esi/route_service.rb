module Esi
  class RouteService < BaseService
    def find(origin, destination, flag: "shortest", avoid: [], connections: [])
      params = { flag: flag }
      params[:avoid] = avoid if avoid.any?
      params[:connections] = connections if connections.any?
      client.get("/route/#{origin}/#{destination}/", params: params)
    end
  end
end
