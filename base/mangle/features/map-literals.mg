Decl ports(M) bound [fn:Map(/string, /number)].
ports(["http": 80, "https": 443, "ssh": 22]).

https_port(Port) :-
  ports(M),
  Port = fn:map:get(M, "https").
