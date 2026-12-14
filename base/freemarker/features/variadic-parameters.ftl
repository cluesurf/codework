<#function sumAll values...>
  <#local total = 0>
  <#list values as v>
    <#local total += v>
  </#list>
  <#return total>
</#function>
${sumAll(1, 2, 3, 4)}
