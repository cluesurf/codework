def with_banner(title)
  result = yield(title.upcase)
  "[#{result}]"
end

puts with_banner("alert") { |text| "#{text}!" }
puts with_banner("ok") { |text| text }
