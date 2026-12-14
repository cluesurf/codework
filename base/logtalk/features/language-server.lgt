% Logtalk LSP uses public/mode/info directives for hover signatures and go-to-definition.
:- object(greeter).

    :- public(greet/2).
    :- mode(greet(+atom, -atom), one).
    :- info(greet/2, [
        comment is 'Formats a greeting for Name.',
        argnames is ['Name', 'Greeting']
    ]).

    greet(Name, Greeting) :-
        atomic_list_concat(['Hello, ', Name, '!'], Greeting).

:- end_object.
