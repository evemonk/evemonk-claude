module Api
  module V1
    class SearchController < BaseController
      def index
        service = Esi::SearchService.new
        render_esi_response(service.search(
          search: params[:search],
          categories: params[:categories],
          strict: params[:strict] == "true"
        ))
      end
    end
  end
end
