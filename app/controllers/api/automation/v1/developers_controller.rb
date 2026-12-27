# frozen_string_literal: true

module Api
  module Automation
    module V1
      # rubocop:disable Style/HashSyntax, Metrics/LineLength
      class DevelopersController < Api::Automation::AutomationController
        load_and_authorize_resource :developer, except: %i[developer]

        def index
          render json: Developer.all
        end

        def show
          render json: @developer, include: [:developments, :divisions => { :include => :developments }]
        end

        def developer
          developpers = Developer.where("lower(company_name) = ?", params["name"].downcase)

          if developpers.count.positive?
            render json: developpers.first, include: [:developments, :divisions => { :include => :developments }]
          else
            render json: {}, status: :not_found
          end
        end
      end
      # rubocop:enable Style/HashSyntax, Metrics/LineLength
    end
  end
end
