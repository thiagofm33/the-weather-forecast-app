class ForecastController < ApplicationController
  rescue_from ActionController::ParameterMissing, with: :handle_missing_parameter

  def index
    term = params.require(:term)
    timezone = params.require(:timezone)
    response = ForecastService.perform(term, timezone).response

    render json: response
  end

  private

  def handle_missing_parameter(error)
    render json: { error: error.message }, status: :unprocessable_entity
  end
end
