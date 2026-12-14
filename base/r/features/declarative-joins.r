library(dplyr)

people <- tibble(
  id = c(1L, 2L, 3L),
  name = c("Ada", "Ben", "Cam"),
  department_id = c(10L, 20L, 10L)
)

departments <- tibble(
  department_id = c(10L, 20L),
  department_name = c("Eng", "Ops")
)

joined <- people |>
  inner_join(departments, by = join_by(department_id)) |>
  arrange(id) |>
  select(name, department_name)

print(joined)
