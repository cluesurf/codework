% math_internal.pl defines:
%   :- module(math_internal, [clamp/4]).
%   clamp(Value, Low, High, Result) :- Result is max(Low, min(High, Value)).
%
% Facade module prelude reexports clamp/4 without exposing math_internal:
:- module(prelude, []).
:- reexport(math_internal, [clamp/4]).

main :-
    prelude:clamp(15, 0, 10, HighClamped),
    prelude:clamp(-2, 0, 10, LowClamped),
    HighClamped =:= 10,
    LowClamped =:= 0,
    format('~d ~d~n', [HighClamped, LowClamped]).
