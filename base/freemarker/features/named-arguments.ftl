<#macro connect host port tls>
  <#local scheme = tls?then("https", "http")>
  ${scheme}://${host}:${port?c}
</#macro>
<@connect tls=true port=443 host="example.com" />
