local
   Base = 10
   fun {AddBase X}
      X + Base
   end
   fun {Caller}
      Base = 100
   in
      {AddBase 5}
   end
in
   {System.show {Caller}}
end
