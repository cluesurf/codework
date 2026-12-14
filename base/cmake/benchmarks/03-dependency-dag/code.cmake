set(DAG_STAGE_compile_DEPENDS "")
set(DAG_STAGE_compile_INPUTS "src/main.c;src/config.h")
set(DAG_STAGE_compile_OUTPUTS "build/app.bin")
set(DAG_STAGE_compile_COMMAND "cc -O2 -o build/app.bin src/main.c")

set(DAG_STAGE_test_DEPENDS "compile")
set(DAG_STAGE_test_INPUTS "build/app.bin;tests/suite.json")
set(DAG_STAGE_test_OUTPUTS "build/test-report.json")
set(DAG_STAGE_test_COMMAND "./build/app.bin --self-test tests/suite.json > build/test-report.json")

set(DAG_STAGE_package_DEPENDS "compile;test")
set(DAG_STAGE_package_INPUTS "build/app.bin;build/test-report.json")
set(DAG_STAGE_package_OUTPUTS "dist/service-1.0.0.tar.gz")
set(DAG_STAGE_package_COMMAND "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json")

function(dag_visit STAGE VISITING_VAR ORDER_VAR)
  set(visiting "${${VISITING_VAR}}")
  set(order "${${ORDER_VAR}}")

  list(FIND visiting "${STAGE}" cycle_idx)
  if(NOT cycle_idx EQUAL -1)
    message(FATAL_ERROR "cycle detected at stage ${STAGE}")
  endif()

  list(FIND order "${STAGE}" seen_idx)
  if(NOT seen_idx EQUAL -1)
    return()
  endif()

  list(APPEND visiting "${STAGE}")
  foreach(dep IN LISTS DAG_STAGE_${STAGE}_DEPENDS)
    dag_visit("${dep}" visiting order)
  endforeach()
  list(APPEND order "${STAGE}")

  set(${ORDER_VAR} "${order}" PARENT_SCOPE)
endfunction()

function(resolve_build_dag TARGET OUT_ORDER)
  set(visiting "")
  set(order "")
  dag_visit("${TARGET}" visiting order)
  set(${OUT_ORDER} "${order}" PARENT_SCOPE)
endfunction()
