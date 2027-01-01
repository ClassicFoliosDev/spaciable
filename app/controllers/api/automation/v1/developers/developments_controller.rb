# frozen_string_literal: true

module Api
  module Automation
    module V1
      module Developers
        class DevelopmentsController < Api::Automation::AutomationController
          load_and_authorize_resource :developer, except: %i[developer]
          load_and_authorize_resource :development, except: %i[index development]

          def index
            render json: @developer.all_developments, include: %i[address material_info phases unit_types]
          end

          def show
            render json: @development, include: %i[address material_info phases unit_types]
          end

          def create
            if !@developer.enable_material_info && @development.material_info
              render json: "Developer does not use Material Info", status: :bad_request
              return
            end

            @development.developer = @developer
            if @development.save
              if @development.development_faqs
                CloneDefaultFaqsJob.perform_later(faqable_type: "Development",
                                                  faqable_id: @development.id,
                                                  country_id: @developer.country_id)
              end
              render json: @development, include: %i[address material_info]
            else
              render json: @development.errors.messages, status: :bad_request
            end
          end

          def update
            if !@developer.enable_material_info && @development.material_info
              render json: "Developer does not use Material Info", status: :bad_request
              return
            end

            @development.developer = @developer
            if @development.update(development_params)
              render json: @development, include: %i[address material_info phases unit_types]
            else
              render json: @development.errors.messages, status: :bad_request
            end
          end

          # Never trust parameters from the scary internet, only allow the white list through.
          # rubocop:disable Metrics/MethodLength
          def development_params
            params.require(:development).permit(
              :name, :division_id, :invoice_indefinately,
              :enable_snagging, :snag_duration,
              address_attributes: %i[postal_number road_name building_name
                                     locality city county postcode id],
              material_info_attributes: material_info_attributes
            )
          end
          # rubocop:enable Metrics/MethodLength

          # rubocop:disable Metrics/MethodLength
          def material_info_attributes
            [
              :id,
              :proliferate,
              :selling_price,
              :reservation_fee,
              :tenure,
              :lease_length,
              :service_charges,
              :council_tax_band,
              :property_type,
              :floor,
              :floorspace,
              :estimated_legal_completion_date,
              :epc_rating,
              :property_construction,
              :property_construction_other,
              :electricity_supply,
              :electricity_supply_other,
              :water_supply,
              :sewerage,
              :sewerage_other,
              :broadband,
              :mobile_signal,
              :mobile_signal_restrictions,
              :parking,
              :building_safety,
              :restrictions,
              :rights_and_easements,
              :flood_risk,
              :planning_permission_or_proposals,
              :accessibility,
              :coalfield_or_mining_areas,
              :other_considerations,
              :warranty_num,
              :mprn,
              :mpan,
              :updated,
              :dependents,
              :heating_fuels_updated,
              :heating_sources_updated,
              :heating_outputs_updated,
              :lease_length,
              :floor,
              heating_fuel_ids: [],
              heating_source_ids: [],
              heating_output_ids: []
            ]
          end
          # rubocop:enable Metrics/MethodLength

        end
      end
    end
  end
end