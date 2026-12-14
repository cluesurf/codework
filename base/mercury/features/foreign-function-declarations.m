:- module foreign_function_declarations.
:- interface.
:- import_module io.

:- func c_abs(int32) = int32.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int32, list, string.

:- pragma foreign_decl("C", "#include <stdlib.h>").

:- pragma foreign_proc("C",
    c_abs(Value::in) = (Result::out),
    [will_not_call_mercury, promise_pure, thread_safe],
    "Result = (int32_t) abs((int) Value);").

main(!IO) :-
    io.format("c_abs(-42)=%d c_abs(17)=%d\n",
        [i32(c_abs(-42i32)), i32(c_abs(17i32))], !IO).
