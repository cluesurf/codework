<#function parsePositive text>
  <#local value = text?number>
  <#if value lte 0>
    <#local trigger = "invalid"?number>
  </#if>
  <#return value>
</#function>
<#macro safeParse text>
  <#attempt>${parsePositive(text)}<#recover>0</#attempt>
</#macro>
<@safeParse text="-4" />, <@safeParse text="12" />
