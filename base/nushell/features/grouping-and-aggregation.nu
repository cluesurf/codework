let salaries = [
  [department, salary];
  ["Eng", 100]
  ["Eng", 140]
  ["Ops", 90]
  ["Ops", 110]
]

let grouped = (
  $salaries
  | group-by department --to-table
  | each {|row|
      {
        department: $row.group
        headcount: ($row.items | length)
        total_salary: ($row.items | get salary | math sum)
      }
    }
)

let high_budget = ($grouped | where total_salary > 200)
print $high_budget
