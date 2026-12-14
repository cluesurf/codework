#version 3.7;
#macro ActiveValue()
  /* Outer comment wrapping a disabled expression
     /* Inner nested comment: 99 */
     disabled = 100
  */
  42
#end
#debug concat(str(ActiveValue(), 0, 0), "\n")
