# frozen_string_literal: true

module OpenMeteo
  class Base
    class << self
      private

      def get(params)
        uri = URI([ base_url, params.to_query ].join("?"))

        parse_response_body(Net::HTTP.get(uri))
      end

      # @todo Create an exception class and use it here.
      def base_url = raise "Not implemented"

      def parse_response_body(body) = JSON.parse(body, symbolize_names: true)
    end
  end
end
