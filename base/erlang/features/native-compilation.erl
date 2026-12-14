% Package a standalone executable with embedded ERTS via relx/rebar3:
% rebar3 as prod release && _build/prod/rel/hello/bin/hello foreground
% (OTP 24+ compiles loaded BEAM code natively via the BeamAsm JIT.)
-module(native_compilation).
-export([main/1]).

main(_Args) ->
    io:format("Hello, Ada!~n").
