def platform_sep : String
  {% if flag?(:win32) %}
    "\\"
  {% else %}
    "/"
  {% end %}
end

puts platform_sep
