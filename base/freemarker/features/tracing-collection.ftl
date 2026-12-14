<#-- FreeMarker runs on the JVM with tracing garbage collection -->
<#assign tail = {"name": "tail"}>
<#assign middle = {"name": "middle", "next": tail}>
<#assign head = {"name": "head", "next": middle}>
<#assign orphan = {"name": "orphanA", "peer": {"name": "orphanB"}}>
<#assign orphan = "">
${head.name} -> ${head.next.name} -> ${head.next.next.name}
