% Erlang, Elixir, Gleam, and LFE share the BEAM VM and invoke each other's
% compiled modules directly with zero serialization overhead.
-module(shared_polyglot_vm_hosting).
-export([demo/0]).

demo() ->
    Set0 = 'Elixir.MapSet':new(),
    Set1 = 'Elixir.MapSet':put(Set0, <<"alpha">>),
    Set2 = 'Elixir.MapSet':put(Set1, <<"beta">>),
    'Elixir.MapSet':size(Set2).
