# Immutable sequence values prevent aliasing, dangling pointers, and races
Def sumVector = /+
Def extendVector = apndr
Def computeThenAppend = [sumVector o 1, extendVector]

computeThenAppend : <<10, 20, 30>, 40>
