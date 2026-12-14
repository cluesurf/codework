:- use_module(library(readutil)).
:- use_module(library(http/http_open)).
:- use_module(library(time)).

main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, BaseUrl, JobsFile, Concurrency),
    strip_trailing_slashes(BaseUrl, CleanBase),
    read_jobs(JobsFile, Jobs),
    run_jobs_pool(CleanBase, Jobs, Concurrency, Results),
    msort(Results, Sorted),
    summarize_results(Sorted, 0, 0, 0, OkCount, FailCount, Checksum),
    format('completed ~d failed ~d checksum ~d~n', [OkCount, FailCount, Checksum]),
    halt(0).

parse_args([BaseAtom, JobsAtom | Rest], BaseStr, JobsStr, Concurrency) :-
    !,
    atom_string(BaseAtom, BaseStr),
    atom_string(JobsAtom, JobsStr),
    (   Rest = [ConcAtom | _],
        catch(atom_number(ConcAtom, ConcVal), _, fail),
        integer(ConcVal),
        ConcVal >= 1
    ->  Concurrency = ConcVal
    ;   Concurrency = 4
    ).
parse_args(_, _, _, _) :-
    format(user_error, 'Usage: main.pl <base_url> <jobs_file> <concurrency>~n', []),
    halt(1).

strip_trailing_slashes(Str, Clean) :-
    string_codes(Str, Codes),
    reverse(Codes, Rev),
    drop_slashes(Rev, CleanRev),
    reverse(CleanRev, CleanCodes),
    string_codes(Clean, CleanCodes).

drop_slashes([0'/ | Rest], Out) :-
    !,
    drop_slashes(Rest, Out).
drop_slashes(Codes, Codes).

read_jobs(File, Jobs) :-
    catch(
        read_file_to_string(File, Content, [encoding(utf8)]),
        Error,
        (   format(user_error, 'Failed to read ~w: ~w~n', [File, Error]),
            halt(1)
        )
    ),
    split_string(Content, "\n", "\r", Lines),
    parse_job_lines(Lines, Jobs).

parse_job_lines([], []).
parse_job_lines([Raw | Rest], Jobs) :-
    split_string(Raw, " \t", " \t", Parts),
    (   Parts = []
    ->  parse_job_lines(Rest, Jobs)
    ;   Parts = [First | _],
        sub_string(First, 0, 1, _, "#")
    ->  parse_job_lines(Rest, Jobs)
    ;   Parts = [JobId, TimeoutStr | _],
        catch(number_string(TimeoutMs, TimeoutStr), _, fail),
        integer(TimeoutMs)
    ->  Jobs = [job(JobId, TimeoutMs) | More],
        parse_job_lines(Rest, More)
    ;   parse_job_lines(Rest, Jobs)
    ).

run_jobs_pool(_, [], _, []) :- !.
run_jobs_pool(BaseUrl, Jobs, Concurrency, Results) :-
    length(Jobs, JobCount),
    WorkerCount is max(1, min(Concurrency, JobCount)),
    message_queue_create(JobQueue),
    message_queue_create(ResultQueue),
    enqueue_jobs(Jobs, JobQueue),
    enqueue_done(WorkerCount, JobQueue),
    spawn_workers(WorkerCount, BaseUrl, JobQueue, ResultQueue, Threads),
    collect_results(JobCount, ResultQueue, Results),
    join_workers(Threads),
    message_queue_destroy(JobQueue),
    message_queue_destroy(ResultQueue).

enqueue_jobs([], _).
enqueue_jobs([Job | Rest], Queue) :-
    thread_send_message(Queue, Job),
    enqueue_jobs(Rest, Queue).

enqueue_done(0, _) :- !.
enqueue_done(N, Queue) :-
    thread_send_message(Queue, done),
    N1 is N - 1,
    enqueue_done(N1, Queue).

spawn_workers(0, _, _, _, []) :- !.
spawn_workers(N, BaseUrl, JobQueue, ResultQueue, [Tid | Rest]) :-
    thread_create(worker_loop(BaseUrl, JobQueue, ResultQueue), Tid, []),
    N1 is N - 1,
    spawn_workers(N1, BaseUrl, JobQueue, ResultQueue, Rest).

worker_loop(BaseUrl, JobQueue, ResultQueue) :-
    thread_get_message(JobQueue, Msg),
    (   Msg == done
    ->  true
    ;   Msg = job(JobId, TimeoutMs),
        execute_job(BaseUrl, JobId, TimeoutMs, Outcome),
        thread_send_message(ResultQueue, JobId-Outcome),
        worker_loop(BaseUrl, JobQueue, ResultQueue)
    ).

collect_results(0, _, []) :- !.
collect_results(N, Queue, [Res | Rest]) :-
    thread_get_message(Queue, Res),
    N1 is N - 1,
    collect_results(N1, Queue, Rest).

join_workers([]).
join_workers([Tid | Rest]) :-
    thread_join(Tid, _),
    join_workers(Rest).

execute_job(BaseUrl, JobId, TimeoutMs, Outcome) :-
    percent_encode(JobId, EncodedId),
    format(string(Url), '~s/job/~s', [BaseUrl, EncodedId]),
    TimeoutSec is max(0.001, TimeoutMs / 1000.0),
    (   catch(
            call_with_time_limit(
                TimeoutSec,
                setup_call_cleanup(
                    http_open(Url, In, [status_code(Status), timeout(TimeoutSec), request_header('Connection'='close')]),
                    read_string(In, _, Body),
                    close(In)
                )
            ),
            _,
            fail
        )
    ->  (   Status =:= 200
        ->  split_string(Body, "", " \t\r\n", [Trimmed]),
            (   catch(number_string(Val, Trimmed), _, fail),
                integer(Val)
            ->  Outcome = ok(Val)
            ;   Outcome = timeout
            )
        ;   Outcome = http_error(Status)
        )
    ;   Outcome = timeout
    ).

percent_encode(Str, Encoded) :-
    utf8_codes_list(Str, Bytes),
    encode_bytes(Bytes, EncBytes),
    string_codes(Encoded, EncBytes).

utf8_codes_list(Str, Bytes) :-
    string_codes(Str, Codes),
    phrase(utf8_encode_codes(Codes), Bytes).

utf8_encode_codes([]) --> [].
utf8_encode_codes([C | Rest]) -->
    (   { C < 0x80 }
    ->  [C]
    ;   { C < 0x800 }
    ->  { B1 is 0xC0 \/ (C >> 6), B2 is 0x80 \/ (C /\ 0x3F) },
        [B1, B2]
    ;   { C < 0x10000 }
    ->  { B1 is 0xE0 \/ (C >> 12), B2 is 0x80 \/ ((C >> 6) /\ 0x3F), B3 is 0x80 \/ (C /\ 0x3F) },
        [B1, B2, B3]
    ;   { B1 is 0xF0 \/ (C >> 18), B2 is 0x80 \/ ((C >> 12) /\ 0x3F), B3 is 0x80 \/ ((C >> 6) /\ 0x3F), B4 is 0x80 \/ (C /\ 0x3F) },
        [B1, B2, B3, B4]
    ),
    utf8_encode_codes(Rest).

encode_bytes([], []).
encode_bytes([B | Rest], Out) :-
    (   is_unreserved(B)
    ->  Out = [B | More]
    ;   Hi is (B >> 4) /\ 0xF,
        Lo is B /\ 0xF,
        hex_char(Hi, Hc),
        hex_char(Lo, Lc),
        Out = [0'%, Hc, Lc | More]
    ),
    encode_bytes(Rest, More).

is_unreserved(B) :-
    (B >= 65, B =< 90)
    ; (B >= 97, B =< 122)
    ; (B >= 48, B =< 57)
    ; B =:= 45 ; B =:= 95 ; B =:= 46 ; B =:= 126.

hex_char(N, C) :-
    (   N < 10
    ->  C is 48 + N
    ;   C is 55 + N
    ).

summarize_results([], Ok, Fail, Sum, Ok, Fail, Sum).
summarize_results([JobId-Outcome | Rest], Ok0, Fail0, Sum0, Ok, Fail, Sum) :-
    (   Outcome = ok(Val)
    ->  format('~s ok ~d~n', [JobId, Val]),
        Ok1 is Ok0 + 1,
        Fail1 = Fail0,
        Sum1 is Sum0 + Val
    ;   Outcome = http_error(Status)
    ->  format('~s http_error ~d~n', [JobId, Status]),
        Ok1 = Ok0,
        Fail1 is Fail0 + 1,
        Sum1 = Sum0
    ;   format('~s timeout~n', [JobId]),
        Ok1 = Ok0,
        Fail1 is Fail0 + 1,
        Sum1 = Sum0
    ),
    summarize_results(Rest, Ok1, Fail1, Sum1, Ok, Fail, Sum).
