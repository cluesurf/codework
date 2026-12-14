<#-- Hot loops tier up on the JVM HotSpot JIT during template evaluation -->
<#function sum_step n>
  <#local total = 0>
  <#list 1..n as i>
    <#local total += i>
  </#list>
  <#return total>
</#function>
${sum_step(100000)}
