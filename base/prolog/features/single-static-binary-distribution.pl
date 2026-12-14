% Build a single standalone executable bundling runtime and program state:
%   swipl --stand_alone=true -g main -o hello -c single-static-binary-distribution.pl
% Or link a zero-shared-library static native executable with GNU Prolog:
%   gplc --no-top-level -L -static single-static-binary-distribution.pl -o hello
greeting("Hello, Ada!").

main :-
    greeting(Message),
    writeln(Message).
