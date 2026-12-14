mut orders = [
  [id, customer, amount];
  [1, "Ada", 40]
  [2, "Maya", 75]
]
$orders = ($orders | append { id: 3, customer: "Maya", amount: 25 })

let sorted_by_customer = ($orders | sort-by customer id)
let maya_orders = ($sorted_by_customer | where customer == "Maya")

print $maya_orders
