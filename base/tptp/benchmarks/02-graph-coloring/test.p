% Conjecture proving existence of a valid 3-coloring with symmetry breaking
include('code.p').

fof(prism_3_colorable, conjecture,
    ?[V0, V1, V2, V3, V4, V5]:
      ( V0 = red & V1 = green & valid_prism_coloring(V0, V1, V2, V3, V4, V5) )).
