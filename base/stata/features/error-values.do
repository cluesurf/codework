local ok_val = (10 / 5) + 5
local err_val = (10 / 0) + 5
display `ok_val'
display `err_val' " (missing propagates: " missing(`err_val') ")"
