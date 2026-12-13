# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishManufacturersController < Api::Automation::AutomationController
        load_and_authorize_resource :finish_manufacturer,  except: %i[manufacturer]

        def index
          render json: FinishManufacturer.all, include: [:finish_types]
        end

        def show
          render json: @finish_manufacturer, status: 200
        end

        def create
          if @finish_manufacturer.save
            render json: @finish_manufacturer, include: [:finish_types]
          else
            render json: @finish_manufacturer.errors.messages, status: 400
          end
        end

        def update
          if @finish_manufacturer.update(finish_manufacturer_params)
            render json: @finish_manufacturer, include: [:finish_types]
          else
            render json: @finish_manufacturer.errors.messages, status: 400
          end
        end

        def manufacturer
          manufacturers = FinishManufacturer.where("lower(name) = ?", params["name"].downcase)
          if manufacturers.count.positive?
            render json: manufacturers.first, include: [:finish_types]
          else
            render json: {}, status: 404
          end
        end

        # Never trust parameters from the scary internet, only allow the white list through.
        def finish_manufacturer_params
          params.require(:finish_manufacturer).permit(
            :name,
            finish_type_ids: []
          )
        end
      end
    end
  end
end