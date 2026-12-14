# Top-level statements execute directly in top-to-bottom order
total = 0
for(step, 1..6) {
    total = $$num_add($$total, 7)
}

message($$total)
