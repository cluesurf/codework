-module(selective_imports).
-compile({no_auto_import, [min/2, max/2, abs/1]}).
-import(stats, [min/2, max/2]).
-export([bounds/2]).

bounds(A, B) ->
    % Only stats:min/2 and stats:max/2 are imported; calling abs(-3) fails to compile.
    {min(A, B), max(A, B)}.
