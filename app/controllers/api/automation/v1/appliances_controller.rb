# frozen_string_literal: true

module Api
  module Automation
    module V1
      class AppliancesController < Api::Automation::AutomationController
        load_and_authorize_resource :appliance, except: %i[appliance]

        def index
          render json: Appliance.all, include: %i[appliance_category appliance_manufacturer]
        end

        def show
          render json: @appliance, include: %i[appliance_category appliance_manufacturer]
        end

        def create
          if @appliance.save
            render json: @appliance, include: %i[appliance_category appliance_manufacturer]
          else
            render json: @appliance.errors.messages, status: :bad_request
          end
        end

        def update
          if @appliance.update(appliance_params)
            render json: @appliance
          else
            render json: @appliance.errors.messages, status: :bad_request
          end
        end

        def appliance
          appliances = Appliance.joins(:appliance_manufacturer)
                                .where("lower(model_num) = ?", params["model_num"].downcase)
                                .where("lower(appliance_manufacturers.name) = ?",
                                       params["manufacturer_name"])

          if appliances.count.positive?
            render json: appliances.first, include: %i[appliance_category appliance_manufacturer]
          else
            render json: {}, status: :not_found
          end
        end

        # Never trust parameters from the scary internet, only allow the white list through.
        def appliance_params
          p = params.require(:appliance).permit(
            :primary_image, :secondary_image, :manual,
            :serial, :source, :warranty_num, :description,
            :warranty_length, :model_num, :e_rating,
            :appliance_manufacturer_id, :appliance_category_id,
            :remove_primary_image, :remove_secondary_image,
            :remove_manual, :guide, :remove_guide,
            :primary_image_cache, :secondary_image_cache,
            :main_uk_e_rating, :supp_uk_e_rating
          )

          %i[remove_primary_image remove_secondary_image remove_manual remove_guide].each do |i|
            p[i] = "0" if p["remove_#{i}"].present?
          end

          p
        end
      end
    end
  end
end
