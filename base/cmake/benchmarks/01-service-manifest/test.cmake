include("${CMAKE_CURRENT_LIST_DIR}/code.cmake")

function(assert_equal LABEL ACTUAL EXPECTED)
  if(NOT "${ACTUAL}" STREQUAL "${EXPECTED}")
    message(FATAL_ERROR "${LABEL}: expected '${EXPECTED}', got '${ACTUAL}'")
  endif()
endfunction()

render_service_manifest("dev" DEV)
assert_equal("DEV_NAME" "${DEV_NAME}" "web-api")
assert_equal("DEV_ENVIRONMENT" "${DEV_ENVIRONMENT}" "dev")
assert_equal("DEV_PORT" "${DEV_PORT}" "8080")
assert_equal("DEV_REPLICAS" "${DEV_REPLICAS}" "1")
assert_equal("DEV_MEMORY_LIMIT_MB" "${DEV_MEMORY_LIMIT_MB}" "512")
assert_equal("DEV_HEALTHCHECK_PATH" "${DEV_HEALTHCHECK_PATH}" "/healthz")
assert_equal("DEV_HEALTHCHECK_INTERVAL" "${DEV_HEALTHCHECK_INTERVAL}" "15")
assert_equal("DEV_HEALTHCHECK_TIMEOUT" "${DEV_HEALTHCHECK_TIMEOUT}" "2")
assert_equal("DEV_HEALTHCHECK_RETRIES" "${DEV_HEALTHCHECK_RETRIES}" "3")

render_service_manifest("prod" PROD)
assert_equal("PROD_ENVIRONMENT" "${PROD_ENVIRONMENT}" "prod")
assert_equal("PROD_REPLICAS" "${PROD_REPLICAS}" "3")
assert_equal("PROD_MEMORY_LIMIT_MB" "${PROD_MEMORY_LIMIT_MB}" "2048")
assert_equal("PROD_HEALTHCHECK_INTERVAL" "${PROD_HEALTHCHECK_INTERVAL}" "5")
assert_equal("PROD_HEALTHCHECK_RETRIES" "${PROD_HEALTHCHECK_RETRIES}" "5")

render_service_manifest("prod" CUSTOM
  REPLICAS 5
  PORT 9090
  MEMORY_LIMIT_MB 4096
  HEALTHCHECK_PATH "/readyz"
)
assert_equal("CUSTOM_REPLICAS" "${CUSTOM_REPLICAS}" "5")
assert_equal("CUSTOM_PORT" "${CUSTOM_PORT}" "9090")
assert_equal("CUSTOM_MEMORY_LIMIT_MB" "${CUSTOM_MEMORY_LIMIT_MB}" "4096")
assert_equal("CUSTOM_HEALTHCHECK_PATH" "${CUSTOM_HEALTHCHECK_PATH}" "/readyz")
assert_equal("CUSTOM_HEALTHCHECK_INTERVAL" "${CUSTOM_HEALTHCHECK_INTERVAL}" "5")

message(STATUS "pass")
