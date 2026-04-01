module Api
  module V1
    class OpportunitiesController < BaseController
      def groups
        service = Esi::OpportunityService.new
        render_esi_response(service.groups)
      end

      def group
        service = Esi::OpportunityService.new
        render_esi_response(service.group(params[:id]))
      end

      def tasks
        service = Esi::OpportunityService.new
        render_esi_response(service.tasks)
      end

      def task
        service = Esi::OpportunityService.new
        render_esi_response(service.task(params[:id]))
      end
    end
  end
end
