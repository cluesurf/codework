<#-- math.ftl defines square; math/test.ftl is only imported on demand -->
<#function square x>
  <#return x * x>
</#function>
<#if runTests!false>
  <#import "math/test.ftl" as mathTest>
  <@mathTest.verify squareFn=square />
</#if>
