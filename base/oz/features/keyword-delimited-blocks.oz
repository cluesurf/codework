local
   fun {ClassifySign N}
      if N > 0 then
         "positive"
      elseif N < 0 then
         "negative"
      else
         "zero"
      end
   end
in
   {System.showInfo {ClassifySign 5}}
   {System.showInfo {ClassifySign ~2}}
   {System.showInfo {ClassifySign 0}}
end
