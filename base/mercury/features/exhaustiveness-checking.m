:- module exhaustiveness_checking.
:- interface.
:- import_module io.

:- type traffic_light
    --->    red
    ;       yellow
    ;       green.

:- func next_light(traffic_light) = traffic_light.
:- pred main(io::di, io::uo) is det.

:- implementation.

% Functions default to det; omitting any constructor causes a determinism error.
next_light(red) = green.
next_light(green) = yellow.
next_light(yellow) = red.

main(!IO) :-
    io.write_line(next_light(red), !IO),
    io.write_line(next_light(green), !IO),
    io.write_line(next_light(yellow), !IO).
