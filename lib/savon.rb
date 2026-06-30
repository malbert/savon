# frozen_string_literal: true

module Savon
  Error                 = Class.new(RuntimeError)
  InitializationError   = Class.new(Error)
  UnknownOptionError    = Class.new(Error)
  UnknownOperationError = Class.new(Error)
  # InvalidResponseError is defined in savon/invalid_response_error
  # (fork customization: exposes #http and #xml on the raised error)

  def self.client(globals = {}, &block)
    Client.new(globals, &block)
  end

  def self.observers
    @observers ||= []
  end

  def self.notify_observers(operation_name, builder, globals, locals)
    observers.inject(nil) do |_response, observer|
      observer.notify(operation_name, builder, globals, locals)
    end
  end
end

require "savon/version"
require "savon/invalid_response_error"
require "savon/client"
require "savon/model"
require "savon/string_utils"
