salaries <- data.frame(
  department = c("Eng", "Eng", "Ops", "Ops"),
  salary = c(100L, 140L, 90L, 110L)
)

grouped <- do.call(
  rbind,
  lapply(split(salaries, salaries$department), function(group) {
    data.frame(
      department = group$department[1L],
      headcount = nrow(group),
      total_salary = sum(group$salary)
    )
  })
)
rownames(grouped) <- NULL
high_budget <- subset(grouped, total_salary > 200L)

print(grouped)
print(high_budget)
