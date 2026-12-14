Decl id_input(Id) bound [fn:Union(/number, /string)].
Decl format_id(Id, Out) bound [fn:Union(/number, /string), /string].

id_input(42).
id_input("ada").

format_id(Id, Out) :-
  id_input(Id),
  :ge(Id, 0),
  Out = fn:string:concat("#", fn:number:to_string(Id)).

format_id(Id, Out) :-
  id_input(Id),
  :match_prefix(Id, ""),
  Out = fn:string:concat("@", Id).
