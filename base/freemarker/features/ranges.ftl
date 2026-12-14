<#assign total = 0>
<#list (2..10)?filter(n -> n % 2 == 0) as n>
  <#assign total += n>
</#list>
${total}
