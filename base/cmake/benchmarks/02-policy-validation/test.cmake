include("${CMAKE_CURRENT_LIST_DIR}/code.cmake")

function(check_case LABEL EXPECT_VALID EXPECT_VIOLATION)
  validate_service_policy(valid violations ${ARGN})
  if(NOT "${valid}" STREQUAL "${EXPECT_VALID}")
    message(FATAL_ERROR "${LABEL}: expected valid=${EXPECT_VALID}, got ${valid} (violations=${violations})")
  endif()
  if(NOT "${EXPECT_VIOLATION}" STREQUAL "")
    list(FIND violations "${EXPECT_VIOLATION}" found_idx)
    if(found_idx EQUAL -1)
      message(FATAL_ERROR "${LABEL}: expected violation '${EXPECT_VIOLATION}', got '${violations}'")
    endif()
  endif()
endfunction()

check_case("valid_dev" TRUE ""
  ENVIRONMENT dev PORT 8080 REPLICAS 1 RUN_AS_NON_ROOT TRUE RUN_AS_USER 10001 IMAGE_TAG v1.4.2)
check_case("valid_prod" TRUE ""
  ENVIRONMENT prod PORT 8443 REPLICAS 3 RUN_AS_NON_ROOT TRUE RUN_AS_USER 10001 IMAGE_TAG v1.4.2)

check_case("invalid_port_zero" FALSE "port_out_of_range"
  ENVIRONMENT prod PORT 0 REPLICAS 3 RUN_AS_NON_ROOT TRUE RUN_AS_USER 10001 IMAGE_TAG v1.4.2)
check_case("invalid_port_high" FALSE "port_out_of_range"
  ENVIRONMENT prod PORT 70000 REPLICAS 3 RUN_AS_NON_ROOT TRUE RUN_AS_USER 10001 IMAGE_TAG v1.4.2)
check_case("invalid_prod_replicas" FALSE "prod_replicas_below_minimum"
  ENVIRONMENT prod PORT 8080 REPLICAS 1 RUN_AS_NON_ROOT TRUE RUN_AS_USER 10001 IMAGE_TAG v1.4.2)
check_case("invalid_root_uid" FALSE "root_user_disallowed"
  ENVIRONMENT prod PORT 8080 REPLICAS 3 RUN_AS_NON_ROOT TRUE RUN_AS_USER 0 IMAGE_TAG v1.4.2)
check_case("invalid_root_flag" FALSE "root_user_disallowed"
  ENVIRONMENT prod PORT 8080 REPLICAS 3 RUN_AS_NON_ROOT FALSE RUN_AS_USER 10001 IMAGE_TAG v1.4.2)
check_case("invalid_empty_tag" FALSE "empty_image_tag"
  ENVIRONMENT prod PORT 8080 REPLICAS 3 RUN_AS_NON_ROOT TRUE RUN_AS_USER 10001 IMAGE_TAG "")

message(STATUS "pass")
