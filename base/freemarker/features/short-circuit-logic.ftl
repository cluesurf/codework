<#assign probeCount = 0>
<#function safeDivides divisor dividend>
  <#return divisor != 0 && (dividend % divisor == 0)>
</#function>
<#function probeSideEffect>
  <#assign probeCount += 1>
  <#return true>
</#function>
<#assign a = safeDivides(0, 10)>
<#assign b = true || probeSideEffect()>
${a?c}, ${b?c}, ${probeCount}
