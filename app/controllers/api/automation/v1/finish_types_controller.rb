# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishTypesController < Api::Automation::AutomationController
        load_and_authorize_resource :finish_type

        def index
          render json: FinishType.all.to_json(only: [:id, :name])
        end

        def create
          if @finish_type.save
            render json: @finish_type.to_json(only: [:id, :name])
          else
            render json: @finish_type.errors.messages, status: 400
          end
        end

        # Never trust parameters from the scary internet, only allow the white list through.
        def finish_type_params
          params.require(:finish_type).permit(
            :name,
            finish_category_ids: []
          )
        end
      end
    end
  end
end
