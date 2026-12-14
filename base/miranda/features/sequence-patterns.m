|| List patterns match empty, singleton, and head-tail sequences cleanly
ends_sum :: [num] -> num
ends_sum []           = 0
ends_sum [only]       = only
ends_sum (first:rest) = first + last rest

results :: [num]
results = [ends_sum [10, 20, 30, 40], ends_sum [7], ends_sum []]
