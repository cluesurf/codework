<#-- @ftlvariable name="name" type="java.lang.String" -->
<#function greet name>
  <#return "Hello, ${name}!">
</#function>
${greet(name!"Ada")}
