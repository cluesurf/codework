function buildFullName
   local tFirst, tLast, tFullName
   put "Ada" into tFirst
   put "Lovelace" into tLast
   put tFirst & " " & tLast into tFullName
   return tFullName -- "Ada Lovelace"
end buildFullName
