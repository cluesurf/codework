function int activeValue() {
  /* Outer block comment containing a nested disabled expression:
     /* Inner block comment: 100 + 200 */
     Still inside the outer comment after the inner block closes. */
  42
}

println("{activeValue()}");
