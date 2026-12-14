-module(unused_binding_diagnostics).
-compile(warnings_as_errors).
-export([compute_area/2]).

compute_area(Width, Height) ->
    % Writing `Extra = Width + Height` fails compilation with:
    % Warning: variable 'Extra' is unused
    _Extra = Width + Height,
    Width * Height.
