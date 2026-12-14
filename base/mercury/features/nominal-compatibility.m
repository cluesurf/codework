:- module nominal_compatibility.
:- interface.
:- import_module io.

:- type account ---> account(int).
:- type customer ---> customer(int).

:- func close_account(account) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module string.

close_account(account(Identifier)) =
    "closed-" ++ string.int_to_string(Identifier).

main(!IO) :-
    Account = account(1),
    _Customer = customer(1),
    % Passing _Customer to close_account/1 is rejected as a nominal type error.
    io.write_string(close_account(Account) ++ "\n", !IO).
