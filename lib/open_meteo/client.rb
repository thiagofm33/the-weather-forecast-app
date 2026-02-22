# frozen_string_literal: true

module OpenMeteo
  class Client < OpenMeteo::Base
    BASE_URL="https://api.open-meteo.com/v1/forecast"

    class << self
      # @param latitude [Numeric]
      # @param longitude [Numeric]
      # @param hourly [String]
      # @return [Hash]
      #
      # @example Basic usage
      #   OpenMeteo::Client.forecast(latitude: 52.52, longitude: 13.41)
      #   # => The forecast data.
      def forecast(timezone, latitude:, longitude:)
        get({
          latitude:,
          longitude:,
          timezone:,
          timeformat: "unixtime",
          hourly: "temperature_2m",
          forecast_days: 1
        })
      end

      private

      def base_url = BASE_URL
    end
  end
end
