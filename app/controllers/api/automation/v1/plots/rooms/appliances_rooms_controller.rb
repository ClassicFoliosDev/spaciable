# frozen_string_literal: true

module Api
  module Automation
    module V1
      module Plots
        module Rooms
          class AppliancesRoomsController < Api::Automation::AutomationController
            load_and_authorize_resource :room
            load_and_authorize_resource :appliance_room, through: :room, only: %i[create]

            def index
              render json: @room.appliances
            end

            def create
              @appliance_room = ApplianceRoom.new(appliance_id: params[:appliance_id],
                                                  room_id: @room.id)

              if @appliance_room.save
                render json: @appliance_room
              else
                render json: @appliance_room.errors.messages, status: :bad_request
              end
            end

            def destroy
              appliance_rooms = @room.appliance_rooms.where(appliance_id: params["appliance_id"])
              if appliance_rooms.one?
                appliance_rooms.first.destroy
                render json: {}, status: :ok
              else
                render json: @appliance_rooms.errors, status: :bad_request
              end
            end

            # Never trust parameters from the scary internet, only allow the white list through.
            def finish_room_params
              params.require(:finish_room).permit(
                :appliance_id
              )
            end
          end
        end
      end
    end
  end
end
