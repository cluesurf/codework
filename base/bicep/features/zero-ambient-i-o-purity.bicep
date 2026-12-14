// Bicep user-defined functions are strictly pure with zero clock, filesystem, or network I/O
@export()
func normalizeName(s string) string => trim(s)

output normalized string = normalizeName(' Ada ')
