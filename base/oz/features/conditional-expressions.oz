local
   fun {Classify Temp}
      Tier = if Temp >= 30 then
         "hot"
      elseif Temp >= 15 then
         "mild"
      else
         "cold"
      end
   in
      Tier
   end
in
   {System.showInfo {Classify 32}}
   {System.showInfo {Classify 20}}
   {System.showInfo {Classify 5}}
end
