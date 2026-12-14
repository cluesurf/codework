/ In-memory columnar table with primary key lookup and secondary group index.
orders:+`id`customer`amount!(1 2 3;("Ada";"Maya";"Maya");40 75 25)
primaryKey:orders[`id]!(!#orders[`id])
byCustomer:=orders[`customer]

lookupCustomer:{[table;index;name]
  rows:index name
  +`id`customer`amount!(table[`id]@rows; table[`customer]@rows; table[`amount]@rows)}

lookupCustomer[orders;byCustomer;"Maya"]
