class ForecastController < ApplicationController
  rescue_from ActionController::ParameterMissing, with: :handle_missing_parameter

  def index
    term = params.require(:term).downcase
    timezone = params.require(:timezone)

    response =
      Rails.cache.fetch("forecast:#{term}:#{timezone}", expires_in: 30.minutes) do
        ForecastService.perform(term, timezone).response
      end

    render json: response
  end

  private

  def handle_missing_parameter(error)
    render json: { error: error.message }, status: :unprocessable_entity
  end
end
