let employees = [
  [name, department, salary];
  ["Ada", "Eng", 140]
  ["Cam", "Eng", 110]
  ["Ben", "Ops", 95]
]

let ranked = (
  $employees
  | group-by department --to-table
  | each {|partition|
      let sorted = ($partition.items | sort-by salary --reverse)
      $sorted | each {|row|
        let higher_count = ($sorted | where salary > $row.salary | length)
        $row | insert rank ($higher_count + 1)
      }
    }
  | flatten
)

print $ranked
