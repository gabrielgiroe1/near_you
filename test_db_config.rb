#!/usr/bin/env ruby

require 'bundler/setup'
require 'yaml'

# Load the database configuration
config_file = File.join(__dir__, 'config', 'database.yml')
puts "Loading config from: #{config_file}"

if File.exist?(config_file)
  config = YAML.load_file(config_file)
  puts "Database config loaded successfully"
  puts "Production config keys: #{config['production'].keys}"

  if config['production'] && config['production']['primary']
    puts "Primary URL: #{config['production']['primary']['url']}"

    # Test database name extraction
    db_url = config['production']['primary']['url']
    if db_url
      db_name = db_url.split('/').last
      puts "Extracted DB name: #{db_name}"
      puts "Queue DB name would be: #{db_name}_queue"
      puts "Cache DB name would be: #{db_name}_cache"
      puts "Cable DB name would be: #{db_name}_cable"
    end
  else
    puts "No primary configuration found"
  end
else
  puts "Database config file not found"
end
