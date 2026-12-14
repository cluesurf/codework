define function active-value () => (result :: <integer>)
  /* Outer comment enclosing a disabled expression
     /* Inner nested comment: 100 + 200 */
     Still commented out until the matching outer delimiter */
  42
end function;

active-value(); // 42
