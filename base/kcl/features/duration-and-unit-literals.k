import units

# KCL provides SI and IEC `units.NumberMultiplier` literals (K, M, G, Ki, Mi, Gi).
twoMinutesMillis: units.NumberMultiplier = 120K
thirtySecondsMillis: units.NumberMultiplier = 30K

timeoutMillis: int = int(twoMinutesMillis) + int(thirtySecondsMillis)
timeoutSeconds: int = timeoutMillis // 1000
memoryBudget: units.NumberMultiplier = 512Mi

assert timeoutMillis == 150000
assert timeoutSeconds == 150
assert int(memoryBudget) == 536870912
