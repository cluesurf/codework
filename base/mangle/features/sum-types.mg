Decl shape(S) bound [
  fn:Union(
    fn:Struct(/kind: /circle, /radius: /float64),
    fn:Struct(/kind: /rect, /width: /float64, /height: /float64)
  )
].

shape({ /kind: /circle, /radius: 2.0 }).
shape({ /kind: /rect, /width: 3.0, /height: 4.0 }).

area(S, A) :-
  shape(S), :match_field(S, /kind, /circle), :match_field(S, /radius, R),
  A = fn:float:mult(3.141592653589793, fn:float:mult(R, R)).

area(S, A) :-
  shape(S), :match_field(S, /kind, /rect),
  :match_field(S, /width, W), :match_field(S, /height, H),
  A = fn:float:mult(W, H).
