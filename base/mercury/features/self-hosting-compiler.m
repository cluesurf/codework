% The Mercury compiler (mmc) is written in Mercury and self-bootstraps:
%   tools/bootcheck --grade hlc.gc
% Stage 1 builds stage 2; stage 2 builds stage 3; bootcheck verifies that
% stage2/compiler/*.c and stage3/compiler/*.c match identically.
:- module self_hosting_compiler.
:- interface.
:- import_module io.

:- func stage_label(int) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

stage_label(Stage) = string.format("mmc-stage-%d", [i(Stage)]).

main(!IO) :-
    io.format("%s == %s\n", [s(stage_label(2)), s(stage_label(3))], !IO).
