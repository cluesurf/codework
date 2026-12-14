is_allowed_role(Role) :-
    memberchk(Role, ["admin", "editor", "viewer"]).

main :-
    (is_allowed_role("editor") -> EditorOk = true ; EditorOk = false),
    (is_allowed_role("guest") -> GuestOk = true ; GuestOk = false),
    EditorOk == true,
    GuestOk == false,
    format('editor=~w guest=~w~n', [EditorOk, GuestOk]).
