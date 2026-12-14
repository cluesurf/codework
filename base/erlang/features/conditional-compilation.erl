-module(conditional_compilation).
-export([platform_sep/0]).

% Compile for Windows targets with: erlc -DWINDOWS conditional_compilation.erl
-ifdef(WINDOWS).
platform_sep() ->
    "\\".
-else.
platform_sep() ->
    "/".
-endif.
