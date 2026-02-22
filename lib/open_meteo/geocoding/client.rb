# frozen_string_literal: true

module OpenMeteo
  module Geocoding
    class Client < OpenMeteo::Base
      BASE_URL='https://geocoding-api.open-meteo.com/v1/search'

      class << self
        # @param term [String]
        # @param count [Int]
        # @return [Hash]
        #
        # @example Basic usage
        #   OpenMeteo::Client.forecast(latitude: 52.52, longitude: 13.41)
        #   # => The location data.
        def search(term, count: 1)
          get({
            count:,
            name: term,
            language: 'en',
            format: 'json'
          })
        end

        private

        def base_url = BASE_URL
      end
    end
  end
end
