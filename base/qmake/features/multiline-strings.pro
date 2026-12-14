# Multi-line double-quoted string preserving the embedded line break
address = "Line 1
Line 2"

lines = $$split(address, $$escape_expand(\n))
message("line count = $$size(lines)")
message($$address)
