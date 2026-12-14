function(validate_service_policy OUT_VALID OUT_VIOLATIONS)
  cmake_parse_arguments(ARG "" "ENVIRONMENT;PORT;REPLICAS;RUN_AS_NON_ROOT;RUN_AS_USER;IMAGE_TAG" "" ${ARGN})

  set(violations "")

  if(NOT ARG_PORT MATCHES "^[0-9]+$" OR ARG_PORT LESS 1 OR ARG_PORT GREATER 65535)
    list(APPEND violations "port_out_of_range")
  endif()

  if(NOT ARG_REPLICAS MATCHES "^[0-9]+$" OR ARG_REPLICAS LESS 1)
    list(APPEND violations "prod_replicas_below_minimum")
  elseif(ARG_ENVIRONMENT STREQUAL "prod" AND ARG_REPLICAS LESS 2)
    list(APPEND violations "prod_replicas_below_minimum")
  endif()

  if(NOT ARG_RUN_AS_NON_ROOT STREQUAL "TRUE" OR NOT ARG_RUN_AS_USER MATCHES "^[0-9]+$" OR ARG_RUN_AS_USER LESS_EQUAL 0)
    list(APPEND violations "root_user_disallowed")
  endif()

  string(STRIP "${ARG_IMAGE_TAG}" trimmed_tag)
  if(trimmed_tag STREQUAL "")
    list(APPEND violations "empty_image_tag")
  endif()

  list(LENGTH violations violation_count)
  if(violation_count EQUAL 0)
    set(${OUT_VALID} TRUE PARENT_SCOPE)
  else()
    set(${OUT_VALID} FALSE PARENT_SCOPE)
  endif()
  set(${OUT_VIOLATIONS} "${violations}" PARENT_SCOPE)
endfunction()
