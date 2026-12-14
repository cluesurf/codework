// Checked by: bicep lint main.bicep (flags no-unused-vars and redundant boolean comparison)
param flag bool = true
var temp = 5

output isActive bool = flag == true
