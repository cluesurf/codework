local
   proc {Script Root}
      X Y
   in
      Root = sol(x:X y:Y)
      [X Y] ::: 1#2
      X \=: Y
   end
   Base = {Space.new Script}
   _ = {Space.ask Base}
   CloneA = {Space.clone Base}
   CloneB = {Space.clone Base}
in
   {Space.inject CloneA proc {$ R} R.x = 1 end}
   {Space.inject CloneB proc {$ R} R.x = 2 end}
   {System.show {Space.merge CloneA}}
   {System.show {Space.merge CloneB}}
end
