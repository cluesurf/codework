-module(boolean_values).
-export([demo/0]).

demo() ->
    IsReady = true,
    HasError = false,
    CanRun = IsReady andalso (not HasError),
    Blocked = (not IsReady) orelse HasError,
    StrictBool = is_boolean(true) andalso (not is_boolean(1)),
    {CanRun, Blocked, StrictBool}.
