include("${CMAKE_CURRENT_LIST_DIR}/code.cmake")

function(assert_equal LABEL ACTUAL EXPECTED)
  if(NOT "${ACTUAL}" STREQUAL "${EXPECTED}")
    message(FATAL_ERROR "${LABEL}: expected '${EXPECTED}', got '${ACTUAL}'")
  endif()
endfunction()

resolve_build_dag("package" EXECUTION_ORDER)

assert_equal("EXECUTION_ORDER" "${EXECUTION_ORDER}" "compile;test;package")
assert_equal("compile.DEPENDS" "${DAG_STAGE_compile_DEPENDS}" "")
assert_equal("compile.OUTPUTS" "${DAG_STAGE_compile_OUTPUTS}" "build/app.bin")
assert_equal("test.DEPENDS" "${DAG_STAGE_test_DEPENDS}" "compile")
assert_equal("test.INPUTS" "${DAG_STAGE_test_INPUTS}" "build/app.bin;tests/suite.json")
assert_equal("test.OUTPUTS" "${DAG_STAGE_test_OUTPUTS}" "build/test-report.json")
assert_equal("package.DEPENDS" "${DAG_STAGE_package_DEPENDS}" "compile;test")
assert_equal("package.INPUTS" "${DAG_STAGE_package_INPUTS}" "build/app.bin;build/test-report.json")
assert_equal("package.OUTPUTS" "${DAG_STAGE_package_OUTPUTS}" "dist/service-1.0.0.tar.gz")

message(STATUS "pass")
