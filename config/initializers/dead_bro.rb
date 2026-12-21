# frozen_string_literal: true

DeadBro.configure do |config|
  config.api_key = ENV["DEAD_BRO_API_KEY"] || Rails.application.credentials.dig(:DEAD_BRO_API_KEY)

  config.enabled = Rails.env.production? && config.api_key.present?

  config.sample_rate = 100

  config.memory_tracking_enabled = true
  config.allocation_tracking_enabled = false
end
