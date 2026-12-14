local
   fun {Middle Triple}
      case Triple of _ # Y # _ then
         Y
      end
   end
in
   {System.show {Middle 1 # 42 # 9}}
   {System.showInfo {Middle "a" # "b" # "c"}}
end
