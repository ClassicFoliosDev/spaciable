# frozen_string_literal: true

module Api
  module Automation
    module V1
      module Developments
        class UnitTypesController < Api::Automation::AutomationController
          load_and_authorize_resource :development
          load_and_authorize_resource :unit_type, except: %i[index unit_type]

          def index
            render json: @development.unit_types
          end

          def show
            render json: @unit_type
          end

          def create
            @unit_type = UnitType.new_by_development(unit_type_params, @development)

            if @unit_type.save
              render json: @unit_type
            else
              render json: @unit_type.errors.messages, status: :bad_request
            end
          end

          def update
            if @unit_type.update(unit_type_params)
              render json: @unit_type
            else
              render json: @unit_type.errors.messages, status: :bad_request
            end
          end

          # Never trust parameters from the scary internet, only allow the white list through.
          def unit_type_params
            params.require(:unit_type).permit(:name, :picture, :external_link, :restricted, phase_ids: [])
          end
        end
      end
    end
  end
end