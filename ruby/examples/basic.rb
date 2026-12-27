# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/compute"

client = HiTechCloudCompute::Client.new
begin
  puts client.services.service.inspect
rescue HiTechCloudCompute::Error => e
  warn "#{e.class}: #{e.message}"
end
