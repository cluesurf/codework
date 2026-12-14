function makeGreeting
   local tGreeting
   put format("Hello, \"world\"\n") into tGreeting
   if the last char of tGreeting is linefeed then
      return tGreeting
   end if
end makeGreeting
