# frozen_string_literal: true

class ForecastService
  Response = Struct.new(:response, :success?, :errors, keyword_init: true)

  def initialize(term, timezone)
    @term = term
    @timezone = timezone
  end

  def perform
    fetch_coordinates(term)
    fetch_forecast_data

    Response.new(success?: true, response: build_response)
  rescue StandardError => e
    Rails.logger.error([ e.message, e.backtrace[0, 3].join("\n") ].join("\n"))

    Response.new(success?: false, errors: [ e.message ])
  end

  private

  attr_reader :term, :coordinates, :forcast_data, :timezone

  def fetch_coordinates(term)
    @coordinates =
      OpenMeteo::Geocoding::Client.search(term)
                                  .fetch(:results, [ {} ])
                                  .first
                                  .slice(:latitude, :longitude)
  end

  def fetch_forecast_data
    @forcast_data = OpenMeteo::Client.forecast(timezone, **coordinates)
  end

  def build_response
    temperature_unit   = forcast_data[:hourly_units][:temperature_2m]
    time_values        = forcast_data[:hourly][:time]
    temperature_values = forcast_data[:hourly][:temperature_2m]

    temperature_by_time = time_values.zip(temperature_values).to_h

    { temperature_unit:, temperature_by_time: }
  end

  class << self
    def perform(term, timezone) = new(term, timezone).perform
  end
end
