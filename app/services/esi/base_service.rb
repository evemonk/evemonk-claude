module Esi
  class BaseService
    attr_reader :client

    def initialize(access_token: nil)
      @client = Client.new(access_token: access_token)
    end

    private

    def fetch_paginated(path, params: {})
      first_response = client.get(path, params: params.merge(page: 1))
      return [] unless first_response.success?

      results = Array(first_response.body)
      total_pages = first_response.pages

      (2..total_pages).each do |page|
        response = client.get(path, params: params.merge(page: page))
        results.concat(Array(response.body)) if response.success?
      end

      results
    end
  end
end
