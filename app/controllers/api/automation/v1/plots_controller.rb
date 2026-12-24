# frozen_string_literal: true

module Api
  module Automation
    module V1
      class PlotsController < Api::Automation::AutomationController
        load_and_authorize_resource :plot, except: %i[plot]

        def show
          render json: @plot, include: [:rooms]
        end

        def plot
          if params["division_name"]
            plots = Plot.joins(:developer, :development, :division)
                        .where("lower(number) = ?", params["plot_num"].downcase)
                        .where("lower(developers.company_name) = ?", params["developer_name"].downcase)
                        .where("lower(divisions.division_name) = ?", params["division_name"].downcase)
                        .where("lower(developments.name) = ?", params["development_name"].downcase)
          else
            plots = Plot.joins(:developer, :development)
                        .where(plots: { division_id: nil} )
                        .where("lower(number) = ?", params["plot_num"].downcase)
                        .where("lower(developers.company_name) = ?", params["developer_name"].downcase)
                        .where("lower(developments.name) = ?", params["development_name"].downcase)
          end

          if plots.one?
            render json: plots.first, include: [:rooms]
          else
            render json: {}, status: 404
          end

        end

      end
    end
  end
end
