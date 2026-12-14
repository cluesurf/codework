# Formatted deterministically by gersemi / cmake-format
function(greet name outVar)
  set(${outVar} "Hello, ${name}!" PARENT_SCOPE)
endfunction()

greet("Ada" greeting)
message(STATUS "${greeting}")
