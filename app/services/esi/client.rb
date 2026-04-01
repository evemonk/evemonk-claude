module Esi
  class Client
    BASE_URL = "https://esi.evetech.net/latest"

    attr_reader :connection, :access_token

    def initialize(access_token: nil)
      @access_token = access_token
      @connection = build_connection
    end

    def get(path, params: {}, headers: {})
      request(:get, path, params: params, headers: headers)
    end

    def post(path, body: nil, params: {}, headers: {})
      request(:post, path, body: body, params: params, headers: headers)
    end

    def put(path, body: nil, params: {}, headers: {})
      request(:put, path, body: body, params: params, headers: headers)
    end

    def delete(path, params: {}, headers: {})
      request(:delete, path, params: params, headers: headers)
    end

    private

    def request(method, path, params: {}, body: nil, headers: {})
      params = default_params.merge(params)

      response = connection.public_send(method, path) do |req|
        req.params.update(params)
        req.headers.update(headers)
        req.body = body.to_json if body
      end

      Response.new(response)
    end

    def build_connection
      config = Rails.application.config.esi

      Faraday.new(url: config.base_url || BASE_URL) do |f|
        f.request :json
        f.response :json, content_type: /\bjson$/
        f.request :retry, max: 3, interval: 0.5, backoff_factor: 2
        f.headers["User-Agent"] = config.user_agent
        f.headers["Accept"] = "application/json"
        f.headers["Authorization"] = "Bearer #{access_token}" if access_token
        f.options.timeout = config.timeout
        f.adapter Faraday.default_adapter
      end
    end

    def default_params
      config = Rails.application.config.esi
      {
        datasource: config.datasource,
        language: config.language
      }
    end
  end
end
