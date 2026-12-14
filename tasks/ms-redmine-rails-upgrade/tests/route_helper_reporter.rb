# frozen_string_literal: true

require "minitest"

# Older Rails versions don't warn when Minitest runs a route helper as a test.
class RouteHelperReporter < Minitest::AbstractReporter
  def start
    @count = 0
  end

  def record(result)
    return unless %w[test_email_path test_email_url].include?(result.name)
    return unless result.source_location&.first.to_s.end_with?("/action_dispatch/routing/route_set.rb")

    @count += 1
  end

  def report
    puts "\nTest email route helper runs: #{@count}"
  end
end

def Minitest.plugin_redmine_route_helpers_init(_options)
  reporter << RouteHelperReporter.new
end

Minitest.extensions << "redmine_route_helpers"
