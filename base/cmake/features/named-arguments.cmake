function(connect)
  cmake_parse_arguments(ARG "TLS" "HOST;PORT;OUT" "" ${ARGN})
  set(scheme "http")
  if(ARG_TLS)
    set(scheme "https")
  endif()
  set(${ARG_OUT} "${scheme}://${ARG_HOST}:${ARG_PORT}" PARENT_SCOPE)
endfunction()

connect(TLS PORT 443 HOST "example.com" OUT endpoint)
message(STATUS "${endpoint}") # https://example.com:443
