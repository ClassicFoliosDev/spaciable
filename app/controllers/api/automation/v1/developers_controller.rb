# frozen_string_literal: true

module Api
  module Automation
    module V1
      class DevelopersController < Api::Automation::AutomationController

        def index
          #render json: Developer.all.pluck("id", "company_name")
          render json: Developer.all.to_json(only: [:id, :company_name])
        end
      end
    end
  end
end
