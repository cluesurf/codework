sequence values = {10, 20, 30, 40, 50}
integer last_val = values[$]
integer prev_val = values[$ - 1]

printf(1, "(%d, %d)\n", {last_val, prev_val})
