-- Shared LiveCode script deploying identically to desktop, mobile, and WebAssembly
function greet pName
   return "Hello, " & pName & "!"
end greet

on startup
   put greet("Ada") & " on " & the platform & return
end startup
