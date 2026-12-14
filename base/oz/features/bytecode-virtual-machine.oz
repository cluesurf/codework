% Compile to portable Mozart VM bytecode (.ozf) and execute on ozengine:
% ozc -c bytecode-virtual-machine.oz -o hello.ozf
% ozengine hello.ozf
functor
import
   System
   Application
define
   {System.showInfo "Hello, Ada!"}
   {Application.exit 0}
end
