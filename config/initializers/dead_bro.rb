# frozen_string_literal: true

DeadBro.configure do |cfg|
  cfg.api_key = ENV["DEAD_BRO_API_KEY"] || Rails.application.credentials.dig(:DEAD_BRO_API_KEY)
end
