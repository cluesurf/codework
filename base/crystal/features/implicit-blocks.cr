def with_banner(title : String, &) : String
  "[#{yield title.upcase}]"
end

puts with_banner("alert") { |text| text + "!" }
puts with_banner("ok") { |text| text }
