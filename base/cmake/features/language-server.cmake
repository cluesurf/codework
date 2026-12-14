# Inspected by neocmakelsp / cmake-language-server for hover & definitions
#[[.rst:
greet
-----
Formats a greeting string for the given recipient name.
]]
function(greet name outVar)
  set(${outVar} "Hello, ${name}!" PARENT_SCOPE)
endfunction()

greet("Ada" banner)
message(STATUS "${banner}")
