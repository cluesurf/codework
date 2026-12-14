% 3-Coloring of the 6-vertex triangular prism graph in TPTP First-Order Form (FOF)

fof(distinct_colors, axiom,
    red != green & red != blue & green != blue).

fof(color_domain, axiom,
    ![C]: ( valid_color(C) <=> ( C = red | C = green | C = blue ) )).

fof(prism_coloring_def, axiom,
    ![V0, V1, V2, V3, V4, V5]:
      ( valid_prism_coloring(V0, V1, V2, V3, V4, V5)
      <=> ( valid_color(V0) & valid_color(V1) & valid_color(V2)
          & valid_color(V3) & valid_color(V4) & valid_color(V5)
          & V0 != V1 & V0 != V2 & V1 != V2
          & V1 != V3 & V2 != V4 & V3 != V4
          & V3 != V5 & V4 != V5 & V0 != V5 ) )).
