def http_label(code : Int32) : String
  case code
  when 200 then "ok"
  when 404 then "not_found"
  when 500 then "server_error"
  else          "other"
  end
end

puts http_label(200)
puts http_label(404)
puts http_label(418)
