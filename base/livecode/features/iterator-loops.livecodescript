function sumWordLengths
   local tWords, tWord, tTotal
   put "ant,bear,cat" into tWords
   put 0 into tTotal
   repeat for each item tWord in tWords
      add the length of tWord to tTotal
   end repeat
   return tTotal -- 10
end sumWordLengths
