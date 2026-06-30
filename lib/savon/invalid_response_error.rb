# frozen_string_literal: true

require "savon"

module Savon
  # Raised when a response body cannot be parsed as XML.
  #
  # Fork customization: exposes the underlying HTTP response (#http) and the
  # raw body (#xml) so callers can inspect them when handling the error.
  class InvalidResponseError < Error
    attr_reader :http, :xml

    def initialize(http, xml)
      @http = http
      @xml = xml
      super("Unable to parse response body:\n#{xml.inspect}")
    end
  end
end
