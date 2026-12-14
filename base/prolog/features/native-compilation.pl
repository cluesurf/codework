% Compile directly to a standalone native binary with GNU Prolog:
%   gplc --no-top-level --min-size native-compilation.pl -o hello && ./hello
% Or build a standalone executable with SWI-Prolog:
%   swipl --stand_alone=true -g main -o hello -c native-compilation.pl && ./hello
main :-
    write('Hello, Ada!'),
    nl.
