parse_positive = (text) ->
  n = tonumber text
  if not n or n <= 0
    error "non-positive input"
  n

safe_parse = (text) ->
  ok, value = pcall parse_positive, text
  if ok then value else 0

print safe_parse("-4"), safe_parse("12")
