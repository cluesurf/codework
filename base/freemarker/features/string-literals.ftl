<#assign greeting = "Hello, \"world\"\n">
<#assign charCount = greeting?length>
<#assign hasNewline = greeting?ends_with("\n")>
length=${charCount}
endsWithNewline=${hasNewline?c}
