% Host C embedding via SWI-Prolog's C API (<SWI-Prolog.h>):
%   PL_initialise(argc, argv);
%   predicate_t pred = PL_predicate("host_run_script", 2, "user");
%   term_t args = PL_new_term_refs(2);
%   PL_put_string_chars(args, "6 * 7");
%   PL_call_predicate(NULL, PL_Q_NORMAL, pred, args);
%   int result; PL_get_integer(args + 1, &result); /* 42 */
%   PL_cleanup(0);

host_run_script(Source, Value) :-
    term_string(Expression, Source),
    Value is Expression.

main :-
    host_run_script("6 * 7", Result),
    Result =:= 42,
    format('result = ~d~n', [Result]).
