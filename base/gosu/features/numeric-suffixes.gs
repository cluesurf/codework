// Gosu fixes literal types with suffixes: b (byte), L (long), f (float), bd (BigDecimal).
var small = 127b
var wide = 1000L
var ratio = 0.5f

print("small=${small} (${Byte.BYTES}B)")
print("wide=${wide} (${Long.BYTES}B)")
print("ratio=${ratio} (${Float.BYTES}B)")
