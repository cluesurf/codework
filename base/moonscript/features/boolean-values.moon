is_ready = true
has_error = false
print is_ready and not has_error
print not is_ready or has_error
-- In MoonScript/Lua only false and nil are falsy; 1 is truthy but not a boolean
print type(1) == "boolean"
