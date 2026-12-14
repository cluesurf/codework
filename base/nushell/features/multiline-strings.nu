let address = "Line 1
Line 2"

let line_list = ($address | lines)
print $address
print ($line_list | length)
