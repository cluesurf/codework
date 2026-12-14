<#assign user = {"profile": {"city": "Berkeley"}}>
<#assign emptyUser = {}>
${(user.profile.city)!"unknown"}
${(emptyUser.profile.city)!"unknown"}
