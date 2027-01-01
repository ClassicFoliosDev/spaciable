# frozen_string_literal: true

module Api
  module Automation
    module V1
      module Developments
        class PhasesController < Api::Automation::AutomationController
          load_and_authorize_resource :development
          load_and_authorize_resource :phase, except: %i[index phase]

          def index
            render json: @development.phases
          end

          def show
            render json: @phase, include: %i[plots]
          end

          def create
          end

          # Never trust parameters from the scary internet, only allow the white list through.
          def phase_params
            params.require(:phase).permit(
              :name,
              :number, :business, :package, :conveyancing, :cpp,
              address_attributes: %i[postal_number road_name building_name
                                     locality city county postcode id]
            )
          end
        end
      end
    end
  end
end