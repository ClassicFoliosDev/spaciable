# frozen_string_literal: true

module Api
  module Automation
    module V1
      class ApplianceManufacturersController < Api::Automation::AutomationController
        load_and_authorize_resource :appliance_manufacturer, except: %i[manufacturer]

        def index
          render json: ApplianceManufacturer.all
        end

        def show
          render json: @appliance_manufacturer, status: :ok
        end

        def create
          if @appliance_manufacturer.save
            render json: @appliance_manufacturer
          else
            render json: @appliance_manufacturer.errors.messages, status: :bad_request
          end
        end

        def update
          if @appliance_manufacturer.update(appliance_manufacturer_params)
            render json: @appliance_manufacturer
          else
            render json: @appliance_manufacturer.errors.messages, status: :bad_request
          end
        end

        def manufacturer
          manufacturers = ApplianceManufacturer.where("lower(name) = ?", params["name"].downcase)
          if manufacturers.count.positive?
            render json: manufacturers.first
          else
            render json: {}, status: :not_found
          end
        end

        # Never trust parameters from the scary internet, only allow the white list through.
        def appliance_manufacturer_params
          params.require(:appliance_manufacturer).permit(
            :name,
            :link
          )
        end
      end
    end
  end
end
