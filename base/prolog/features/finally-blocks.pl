:- dynamic log_entry/1.

run_with_cleanup(ShouldFail) :-
    setup_call_cleanup(
        assertz(log_entry("open")),
        (ShouldFail == true -> throw(forced_failure) ; true),
        assertz(log_entry("closed"))
    ).

collect_log(ShouldFail, Log) :-
    retractall(log_entry(_)),
    catch(run_with_cleanup(ShouldFail), forced_failure, true),
    findall(Entry, log_entry(Entry), Log).

main :-
    collect_log(false, NormalLog),
    collect_log(true, ErrorLog),
    NormalLog == ["open", "closed"],
    ErrorLog == ["open", "closed"],
    format('normal=~w error=~w~n', [NormalLog, ErrorLog]).
