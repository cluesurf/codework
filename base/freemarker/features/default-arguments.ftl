<#function greet name punctuation="!">
  <#return "Hello, ${name}${punctuation}">
</#function>
${greet("Ada")}
${greet("Ada", "?")}
