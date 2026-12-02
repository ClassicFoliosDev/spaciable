# frozen_string_literal: true

module Api
  module Automation
    module V1
      class FinishCategoriesController < Api::Automation::AutomationController

        def index
          render json: FinishCategory.all.to_json(only: [:id, :name])
        end
      end
    end
  end
end
