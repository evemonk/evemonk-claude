module Esi
  class Response
    attr_reader :raw_response

    delegate :status, to: :raw_response

    def initialize(raw_response)
      @raw_response = raw_response
    end

    def body
      raw_response.body
    end

    def success?
      status.between?(200, 299)
    end

    def not_modified?
      status == 304
    end

    def error?
      status >= 400
    end

    def pages
      raw_response.headers["x-pages"]&.to_i || 1
    end

    def etag
      raw_response.headers["etag"]
    end

    def expires
      raw_response.headers["expires"]
    end

    def error_message
      return nil unless error?

      body.is_a?(Hash) ? body["error"] : body.to_s
    end
  end
end
