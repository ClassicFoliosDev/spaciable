# frozen_string_literal: true

module Api
  module Automation
    module V1
      module Plots
        class RoomsController < Api::Automation::AutomationController
          load_and_authorize_resource :plot
          load_resource :room, only: %i[edit update destroy]
          load_and_authorize_resource :room, except: %i[edit update destroy room]

          def index
            render json: @plot.rooms, include: [:appliances, :finishes]
          end

          def create
            @room = @plot.plot_rooms.build(@room.attributes)
            if @room.save
              render json: @room, include: [:appliances, :finishes]
            else
              render json: @room.errors.messages, status: 400
            end
          end

          def update
            if @room.update(room_params)
              render json: @room, include: [:appliances, :finishes]
            else
              render json: @room.errors.messages, status: 400
            end
          end

          def show
            render json: @room
          end

          def destroy
            @room.destroy
            render json: @room.errors
          end

          def room
            rooms = @plot.rooms.where("lower(name) = ?", params["name"].downcase)

            if rooms.one?
              render json: rooms.first, include: [:appliances, :finishes]
            else
              render json: {}, status: 404
            end
          end

          # Never trust parameters from the scary internet, only allow the white list through.
          def room_params
            params.require(:room).permit(
              :name,
              :icon_name
            )
          end

          def set_parent
           @parent = @plot
          end

        end
      end
    end
  end
end
