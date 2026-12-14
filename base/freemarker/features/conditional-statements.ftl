<#assign log = []>
<#macro record_sign n>
  <#if n gt 0>
    <#assign log = log + ["pos"]>
  <#elseif n == 0>
    <#assign log = log + ["zero"]>
  <#else>
    <#assign log = log + ["neg"]>
  </#if>
</#macro>
<@record_sign n=5 />
${log?join(", ")}
