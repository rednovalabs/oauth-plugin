$LOAD_PATH.unshift(File.dirname(__FILE__))
$LOAD_PATH.unshift(File.join(File.dirname(__FILE__), '..', 'lib'))
require 'rspec'

RSpec.configure do |config|
  # The existing specs use the legacy `should` / `should_receive` / `stub` syntax.
  # Enable both syntaxes so they keep working under RSpec 3 without a full rewrite.
  config.expect_with(:rspec) { |c| c.syntax = %i[should expect] }
  config.mock_with(:rspec) { |c| c.syntax = %i[should expect] }
end
