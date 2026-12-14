% rebar.config:
% {erl_opts, [debug_info]}.
% {deps, []}.
%
% src/hello_demo.app.src:
% {application, hello_demo, [
%     {description, "hello-demo"},
%     {vsn, "0.1.0"},
%     {applications, [kernel, stdlib]}
% ]}.
%
% Build cleanly with: rebar3 compile
-module(package_manager).
-export([main/0]).

main() ->
    io:format("hello-demo~n").
