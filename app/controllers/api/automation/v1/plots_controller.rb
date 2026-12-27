# frozen_string_literal: true

module Api
  module Automation
    module V1
      class PlotsController < Api::Automation::AutomationController
        load_and_authorize_resource :plot, except: %i[plot]

        def show
          render json: @plot, include: %i[rooms]
        end

        # rubocop:disable Metrics/AbcSize, Metrics/MethodLength, Style/ConditionalAssignment
        def plot
          if params["division_name"]
            plots = Plot.joins(:developer, :development, :division)
                        .where("lower(number) = ?",
                               params["plot_num"].downcase)
                        .where("lower(developers.company_name) = ?",
                               params["developer_name"].downcase)
                        .where("lower(divisions.division_name) = ?",
                               params["division_name"].downcase)
                        .where("lower(developments.name) = ?",
                               params["development_name"].downcase)
          else
            plots = Plot.joins(:developer, :development)
                        .where(plots: { division_id: nil })
                        .where("lower(number) = ?",
                               params["plot_num"].downcase)
                        .where("lower(developers.company_name) = ?",
                               params["developer_name"].downcase)
                        .where("lower(developments.name) = ?",
                               params["development_name"].downcase)
          end

          if plots.one?
            render json: plots.first, include: %i[rooms]
          else
            render json: {}, status: :not_found
          end
        end
        # rubocop:enable Metrics/AbcSize, Metrics/MethodLength, Style/ConditionalAssignment
      end
    end
  end
end
