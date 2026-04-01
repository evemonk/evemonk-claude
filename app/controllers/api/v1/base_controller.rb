module Api
  module V1
    class BaseController < ApplicationController
      skip_forgery_protection

      rescue_from ActiveRecord::RecordNotFound, with: :not_found

      private

      def esi_client(access_token = nil)
        @esi_client ||= Esi::Client.new(access_token: access_token || request.headers["Authorization"]&.delete_prefix("Bearer "))
      end

      def not_found
        render json: { error: "Not found" }, status: :not_found
      end

      def render_esi_response(response)
        if response.success?
          render json: response.body
        else
          render json: { error: response.error_message }, status: response.status
        end
      end
    end
  end
end
