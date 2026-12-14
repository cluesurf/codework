-module(multiline_strings).
-export([address/0, line_count/0]).

address() ->
    """
    Line 1
    Line 2
    """.

line_count() ->
    length(string:split(address(), "\n", all)).
