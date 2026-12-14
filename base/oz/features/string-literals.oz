local
   Greeting = "Hello, \"world\"\n"
   CharCount = {Length Greeting}
   EndsWithLF = ({List.last Greeting} == &\n)
in
   {System.showInfo Greeting}
   {System.show CharCount}
   {System.show EndsWithLF}
end
