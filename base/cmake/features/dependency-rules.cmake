add_custom_command(
  OUTPUT summary.json
  COMMAND ${CMAKE_COMMAND} -E copy raw.csv summary.json
  DEPENDS raw.csv
)
add_custom_command(
  OUTPUT report.html
  COMMAND ${CMAKE_COMMAND} -E copy summary.json report.html
  DEPENDS summary.json
)
add_custom_target(build_report ALL DEPENDS report.html)
