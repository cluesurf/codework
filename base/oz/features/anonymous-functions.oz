local
   fun {MakeAdder Step}
      fun {$ Value}
         Value + Step
      end
   end
   AddFive = {MakeAdder 5}
   AddTen = {MakeAdder 10}
in
   {System.show {AddFive 7}}
   {System.show {AddTen 3}}
end
