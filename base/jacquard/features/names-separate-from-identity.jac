-- Both names hash to the exact same canonical definition in the store
add_one : (Int) ->{} Int
add_one(x) = x + 1

increment : (Int) ->{} Int
increment(x) = x + 1

-- Names are pointers to content hashes, so add_one and increment share one stored entry
