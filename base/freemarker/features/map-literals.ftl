<#assign ports = {"http": 80, "https": 443, "ssh": 22}>
<#assign securePort = ports["https"]>
https=${securePort}
keys=${ports?keys?join(", ")}
