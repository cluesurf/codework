<#assign address = "Line 1
Line 2">
<#assign lines = address?split("\n")>
lines=${lines?size}
${address}
