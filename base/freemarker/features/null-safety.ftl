<#assign cities = {"BKY": "Berkeley"}>
<#function findCity code>
  <#return (cities[code])!"unknown">
</#function>
${findCity("BKY")}
${findCity("ZZZ")}
