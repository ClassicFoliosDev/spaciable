# frozen_string_literal: true

module Api
  module Automation
    module V1
      class ApplianceCategoriesController < Api::Automation::AutomationController
        load_and_authorize_resource :appliance_category, except: %i[category]

        def index
          render json: ApplianceCategory.all
        end

        def show
          render json: @appliance_category, status: :ok
        end

        def create
          if @appliance_category.save
            render json: @appliance_category
          else
            render json: @appliance_category.errors.messages, status: :bad_request
          end
        end

        def update
          if @appliance_category.update(appliance_category_params)
            render json: @appliance_category
          else
            render json: @appliance_category.errors.messages, status: :bad_request
          end
        end

        def category
          categories = ApplianceCategory.where("lower(name) = ?", params["name"].downcase)
          if categories.count.positive?
            render json: categories.first
          else
            render json: {}, status: :not_found
          end
        end

        # Never trust parameters from the scary internet, only allow the white list through.
        def appliance_category_params
          params.require(:appliance_category).permit(
            :name, :register
          )
        end
      end
    end
  end
end
