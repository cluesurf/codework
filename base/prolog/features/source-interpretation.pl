% Run directly from source with zero prior compilation or build artifacts:
%   swipl -q -s source-interpretation.pl -t main
greeting("Hello, Ada!").

main :-
    greeting(Message),
    writeln(Message).
