def http_label(code)
  case code
  in 200
    "ok"
  in 404
    "not_found"
  in 500
    "server_error"
  else
    "other"
  end
end

puts http_label(200)
puts http_label(404)
puts http_label(418)
