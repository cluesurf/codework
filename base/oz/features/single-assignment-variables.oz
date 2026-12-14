local
   Answer
   Status
in
   Answer = 42
   Answer = 42
   try
      Answer = 99
      Status = rebound
   catch _ then
      Status = conflict(existing:Answer attempted:99)
   end
   {System.show Answer}
   {System.show Status}
end
