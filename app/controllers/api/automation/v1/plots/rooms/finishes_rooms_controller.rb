# frozen_string_literal: true

module Api
  module Automation
    module V1
      module Plots
        module Rooms
          class FinishesRoomsController < Api::Automation::AutomationController
            load_and_authorize_resource :room
            load_and_authorize_resource :finish_room, through: :room, only: %i[create]

            def index
              render json: @room.finishes
            end

            def create
              @finish_room = FinishRoom.new(finish_id: params[:finish_id],
                                            room_id: @room.id)

              if @finish_room.save
                render json: @finish_room
              else
                render json: @finish_room.errors.messages, status: :bad_request
              end
            end

            def destroy
              finish_rooms = @room.finish_rooms.where(finish_id: params["finish_id"])
              if finish_rooms.one?
                finish_rooms.first.destroy
                render json: {}, status: :ok
              else
                render json: @finish_room.errors, status: :bad_request
              end
            end

            # Never trust parameters from the scary internet, only allow the white list through.
            def finish_room_params
              params.require(:finish_room).permit(
                :finish_id
              )
            end
          end
        end
      end
    end
  end
end
