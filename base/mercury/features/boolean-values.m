:- module boolean_values.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module bool, int.

main(!IO) :-
    IsReady = yes,
    HasError = no,
    CanProceed = bool.and(IsReady, bool.not(HasError)),
    ShouldStop = bool.or(bool.not(IsReady), HasError),
    Comparison = ( if 3 > 5 then yes else no ),
    Disjunction = bool.or(no, Comparison),
    % Passing integer 1 where bool is required is a compile-time type error.
    io.write_line({CanProceed, ShouldStop, Disjunction}, !IO).
