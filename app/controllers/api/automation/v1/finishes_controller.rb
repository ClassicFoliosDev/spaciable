# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishesController < Api::Automation::AutomationController

        def index
          render json: Finish.all.to_json(only: [:id, :name, :description, :finish_category_id, :finish_type_id, :finish_manufacturer_id])
        end
      end
    end
  end
end
