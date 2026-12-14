<#ftl output_format="HTML">
<#assign untrusted = "<script>alert(1)</script>">
<#assign link = "javascript:alert(1)">
<p>${untrusted}</p>
<a href="${link?starts_with('https://')?then(link, '#')}">Profile</a>
