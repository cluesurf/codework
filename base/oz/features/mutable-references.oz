local
   proc {AddFive Cell}
      Cell := @Cell + 5
   end
   Total = {NewCell 10}
in
   {AddFive Total}
   {System.show @Total}
end
