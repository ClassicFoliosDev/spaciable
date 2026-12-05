# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishesController < Api::Automation::AutomationController
        load_and_authorize_resource :finish
        FinishParams = [:id, :name, :description, :finish_category_id, :finish_type_id, :finish_manufacturer_id]

        def index
          render json: Finish.all.to_json(only: FinishesController::FinishParams)
        end

        def show
          render json: @finish.to_json(only: FinishesController::FinishParams)
        end

        def create
          if @finish.save
            render json: @finish.to_json(only: FinishesController::FinishParams)
          else
            render json: @finish.errors.messages, status: 400
          end
        end

        # Never trust parameters from the scary internet, only allow the white list through.
        def finish_params
          p = params.require(:finish).permit(
            :name,
            :description,
            :finish_category_id,
            :finish_type_id,
            :finish_manufacturer_id,
            :picture,
            :remove_picture,
            :picture_cache,
            documents_attributes: %i[id title file _destroy]
          )
          p[:remove_picture] = "0" if p[:picture].present?
          p
        end
      end
    end
  end
end
