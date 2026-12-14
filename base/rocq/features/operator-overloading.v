From Coq Require Import ZArith.
Open Scope Z_scope.

Record Vec2 := MkVec2 { vx : Z; vy : Z }.

Definition vec2_add (a b : Vec2) : Vec2 :=
  MkVec2 (vx a + vx b) (vy a + vy b).

Declare Scope vec2_scope.
Delimit Scope vec2_scope with vec2.
Infix "+" := vec2_add : vec2_scope.

Example vec2_sum :
  (MkVec2 1 2 + MkVec2 3 4)%vec2 = MkVec2 4 6 := eq_refl.
