% Generate browsable HTML docs with OTP's built-in EDoc tool:
% erl -noshell -eval 'edoc:files(["built_in_documentation_generator.erl"], [{dir, "doc"}]), halt().'
-module(built_in_documentation_generator).
-moduledoc "Pricing helpers documented with EDoc and EEP-48 chunks.".
-export([add_tax/2]).

%% @doc Computes the total price after applying a fractional tax rate.
%% @param Price Base item price before tax.
%% @param Rate Fractional tax rate (for example 0.08 for 8%).
%% @returns Final price including tax.
-doc "Computes the total price after applying `Rate` to `Price`.".
-spec add_tax(number(), float()) -> float().
add_tax(Price, Rate) ->
    Price * (1.0 + Rate).
