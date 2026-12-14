lookup_port(Service, Port) :-
    Ports = ports{http: 80, https: 443, ssh: 22},
    atom_string(Key, Service),
    Port = Ports.get(Key).

main :-
    lookup_port("https", HttpsPort),
    lookup_port("ssh", SshPort),
    HttpsPort =:= 443,
    SshPort =:= 22,
    format('https=~d ssh=~d~n', [HttpsPort, SshPort]).
