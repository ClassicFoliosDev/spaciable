# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishCategoriesController < Api::Automation::AutomationController
        load_and_authorize_resource :finish_category, except: %i[category]

        def index
          render json: FinishCategory.all
        end

        def show
          render json: @finish_category, status: 200
        end

        def create
          if @finish_category.save
            render json: @finish_category
          else
            render json: @finish_category.errors.messages, status: 400
          end
        end

        def update
          if @finish_category.update(finish_category_params)
            render json: @finish_category
          else
            render json: @finish_category.errors.messages, status: 400
          end
        end

        def category
          categories = FinishCategory.where("lower(name) = ?", params["name"].downcase)
          if categories.count.positive?
            render json: categories.first
          else
            render json: {}, status: 404
          end
        end

         # Never trust parameters from the scary internet, only allow the white list through.
        def finish_category_params
          params.require(:finish_category).permit(
            :name
          )
        end
      end
    end
  end
end
