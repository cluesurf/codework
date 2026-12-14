<#function greet name>
  <#if name?has_content>
    <#return "Hello, ${name}!">
  <#else>
    <#return "Hello!">
  </#if>
</#function>
${greet("Ada")}
