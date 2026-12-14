:- module record_update.
:- interface.
:- import_module bool, io.

:- type profile
    --->    profile(
                name   :: string,
                role   :: string,
                active :: bool
            ).

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

main(!IO) :-
    Original = profile("Ada", "member", yes),
    Promoted = Original ^ role := "admin",
    io.format("promoted=%s (%s), original=%s\n",
        [s(Promoted ^ name), s(Promoted ^ role), s(Original ^ role)], !IO).
