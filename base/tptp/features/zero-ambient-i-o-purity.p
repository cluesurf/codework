% TPTP provides no clock, filesystem, or host I/O primitives
fof(normalize_name_ada, axiom,
    normalize_name(" Ada ") = "Ada" ).

fof(normalize_deterministic, axiom,
    ![S, R1, R2]:
      ( (normalize_name(S) = R1 & normalize_name(S) = R2) => R1 = R2 ) ).

fof(normalize_check, conjecture,
    normalize_name(" Ada ") = "Ada" ).
