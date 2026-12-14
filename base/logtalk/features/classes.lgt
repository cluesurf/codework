:- object(bank_account, instantiates(bank_account)).
    :- public([owner/1, balance/1, deposit/2]).
    :- dynamic([owner/1, balance/1]).
    deposit(Amount, Updated) :-
        ::retract(balance(Old)),
        Updated is Old + Amount,
        ::asserta(balance(Updated)).
:- end_object.

:- object(ada_account, instantiates(bank_account)).
    owner('Ada').
    balance(100).
:- end_object.

:- object(grace_account, instantiates(bank_account)).
    owner('Grace').
    balance(100).
:- end_object.
