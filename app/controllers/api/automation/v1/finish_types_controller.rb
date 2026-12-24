# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishTypesController < Api::Automation::AutomationController
        load_and_authorize_resource :finish_type, except: %i[find]

        def index
          render json: FinishType.all, include: [:finish_categories, :finish_manufacturers]
        end

        def show
          render json: @finish_type, status: 200
        end

        def create
          if @finish_type.save
            render json: @finish_type, include: [:finish_categories, :finish_manufacturers]
          else
            render json: @finish_type.errors.messages, status: 400
          end
        end

        def update
          if @finish_type.update(finish_type_params)
            render json: @finish_type, include: [:finish_categories, :finish_manufacturers]
          else
            render json: @finish_type.errors.messages, status: 400
          end
        end

        def find
          finish_types = FinishType.where("lower(name) = ?", params["name"].downcase)
          if finish_types.count.positive?
            render json: finish_types.first, include: [:finish_categories, :finish_manufacturers]
          else
            render json: {}, status: 404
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
