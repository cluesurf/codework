<#assign isReady = true>
<#assign hasError = false>
${(isReady && !hasError)?c}
${(!isReady || hasError)?c}
${(1)?is_boolean?c}
