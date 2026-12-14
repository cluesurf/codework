<#assign base = 10>
<#function addBase x>
  <#return x + base>
</#function>
<#function callWithLocal>
  <#local base = 100>
  <#return addBase(5)>
</#function>
${callWithLocal()}
