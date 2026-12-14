local
   fun {PropagateLeq Store}
      Derived = {NewCell Store}
   in
      for Left in Store do
         case Left of leq(X Y) then
            for Right in Store do
               case Right of leq(Y2 Z) then
                  if Y == Y2 andthen {Not {List.member leq(X Z) @Derived}} then
                     Derived := {Append @Derived [leq(X Z)]}
                  end
               end
            end
         end
      end
      if {Length @Derived} == {Length Store} then
         @Derived
      else
         {PropagateLeq @Derived}
      end
   end
   Store = {PropagateLeq [leq(a b) leq(b c)]}
in
   {System.show Store}
end
