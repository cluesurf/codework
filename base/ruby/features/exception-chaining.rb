class ParseError < StandardError; end
class ConfigError < StandardError; end

def load_config_port(text)
  begin
    Integer(text, 10)
  rescue ArgumentError => error
    raise ParseError, error.message
  end
rescue ParseError => parse_error
  raise ConfigError, "invalid port: #{text}", cause: parse_error
end

puts load_config_port("8080")

begin
  load_config_port("abc")
rescue ConfigError => error
  puts "#{error.class} caused by #{error.cause.class}"
end
