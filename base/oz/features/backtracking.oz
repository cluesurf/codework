local
   proc {Color C}
      choice C = red
      [] C = green
      [] C = blue
      end
   end
   proc {Allowed C}
      C = blue
   end
   proc {Query C}
      {Color C}
      {Allowed C}
   end
in
   {System.show {Search.base.one Query}}
end
