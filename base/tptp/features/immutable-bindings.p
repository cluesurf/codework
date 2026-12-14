tff(port_type, type, port: $int).
tff(next_port_type, type, next_port: $int).

tff(port_def, axiom, port = 8080).
tff(next_port_def, axiom, next_port = $sum(port, 1)).

% Asserting port = 9090 contradicts the immutable definition port = 8080
tff(port_check, conjecture,
    next_port = 8081 & port != 9090 ).
