def format_value(kind, value)
  case kind
  when "json"
    require "json"
    JSON.generate(value)
  when "yaml"
    require "yaml"
    YAML.dump(value)
  else
    raise ArgumentError, "unsupported format: #{kind}"
  end
end

puts format_value("json", 7)
puts format_value("yaml", 7)
