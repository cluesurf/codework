(local address "Line 1
Line 2")

(local lines
  (icollect [line (string.gmatch address "[^\n]+")]
    line))

(print (length lines))
