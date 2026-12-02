# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishTypesController < Api::Automation::AutomationController

        def index
          render json: FinishType.all.to_json(only: [:id, :name])
        end
      end
    end
  end
end
