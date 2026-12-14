-module(constant_declarations).
-export([total_attempts/1]).

-define(MAX_RETRIES, 3).

total_attempts(Extra) ->
    ?MAX_RETRIES + Extra.
