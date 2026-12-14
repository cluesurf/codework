% pack.pl manifest for SWI-Prolog's built-in package manager (library(prolog_pack)):
%   name('hello-demo').
%   title('Minimal hello-demo package').
%   version('0.1.0').
%
% Install and build cleanly with:
%   swipl -g "pack_install('.', [interactive(false)]), halt"
:- module(hello_demo, [main/0]).

main :-
    writeln("hello-demo").
