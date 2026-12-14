local
   fun {Parity N}
      Label = if N mod 2 == 0 then "even" else "odd" end
   in
      Label
   end
in
   {System.showInfo {Parity 4}}
   {System.showInfo {Parity 7}}
end
