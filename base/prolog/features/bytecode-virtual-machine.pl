% Compile into portable WAM bytecode (.qlf) and run on the SWI-Prolog VM:
%   swipl -q -g "qcompile('bytecode-virtual-machine.pl'), halt"
%   swipl -q -x bytecode-virtual-machine.qlf -t main
greeting("Hello, Ada!").

main :-
    greeting(Message),
    writeln(Message).
