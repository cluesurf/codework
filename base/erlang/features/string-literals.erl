-module(string_literals).
-export([inspect_greeting/0]).

inspect_greeting() ->
    Greeting = "Hello, \"world\"\n",
    {Greeting, length(Greeting)}.
