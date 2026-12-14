<#assign words = ["ant", "bear", "cat"]>
<#assign total = 0>
<#list words as word>
  <#assign total += word?length>
</#list>
${total}
