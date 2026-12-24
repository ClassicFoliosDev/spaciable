# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishesController < Api::Automation::AutomationController
        load_and_authorize_resource :finish, except: %i[finish]
        FinishParams = [:id, :name, :description, :finish_category_id, :finish_type_id, :finish_manufacturer_id]

        def index
          render json: Finish.all, include: [:finish_category, :finish_type, :finish_manufacturer]
        end

        def show
          render json: @finish, include: [:finish_category, :finish_type, :finish_manufacturer]
        end

        def create
          if @finish.save
            render json: @finish,include: [:finish_category, :finish_type, :finish_manufacturer]
          else
            render json: @finish.errors.messages, status: 400
          end
        end

       def update
          if @finish.update(finish_params)
            render json: @finish,include: [:finish_category, :finish_type, :finish_manufacturer]
          else
            render json: @finish.errors.messages, status: 400
         end
       end

       def finish
          finishes = Finish.where("lower(name) = ?", params["name"].downcase)
          if finishes.count.positive?
            render json: finishes.first, include: [:finish_category, :finish_type, :finish_manufacturer]
          else
            render json: {}, status: 404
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
