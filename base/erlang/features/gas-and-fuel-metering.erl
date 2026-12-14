-module(gas_and_fuel_metering).
-export([execute/2, demo/0]).

% BEAM schedules processes by deterministic reduction counts; an explicit fuel
% counter enforces a hard per-call step budget that traps safely on exhaustion.
spin(0, Done, Fuel) ->
    {ok, Done, Fuel};
spin(_Remaining, _Done, 0) ->
    {trap, out_of_fuel};
spin(Remaining, Done, Fuel) when Remaining > 0, Fuel > 0 ->
    spin(Remaining - 1, Done + 1, Fuel - 1).

execute(Iterations, FuelBudget) when Iterations >= 0, FuelBudget >= 0 ->
    spin(Iterations, 0, FuelBudget).

demo() ->
    Small = execute(5, 500),
    Large = execute(100000, 500),
    {Small, Large}.
