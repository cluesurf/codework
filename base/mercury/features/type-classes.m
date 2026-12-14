:- module type_classes.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module bool, string.

:- typeclass printable(T) where [
    func render(T) = string
].

:- instance printable(int) where [
    func(render/1) is string.int_to_string
].

:- instance printable(bool) where [
    func(render/1) is render_bool
].

:- func render_bool(bool) = string.
render_bool(yes) = "true".
render_bool(no) = "false".

:- func format_pair(A, B) = string <= (printable(A), printable(B)).
format_pair(First, Second) = render(First) ++ ", " ++ render(Second).

main(!IO) :-
    io.write_string(format_pair(7, yes) ++ "\n", !IO).
