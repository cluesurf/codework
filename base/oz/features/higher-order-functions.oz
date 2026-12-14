local
   fun {ApplyTwice Fn Value}
      {Fn {Fn Value}}
   end
in
   {System.show {ApplyTwice fun {$ X} X + 3 end 4}}
   {System.show {ApplyTwice fun {$ X} X * 2 end 3}}
end
