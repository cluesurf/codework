R: Classify scores using M: pattern matching and range guards
*CLASSIFY
T: Enter score:
A: #SCORE
M: 100
TY: perfect
JY: *DONE
T(#SCORE >= 80): strong
J(#SCORE >= 80): *DONE
T(#SCORE >= 60): passing
J(#SCORE >= 60): *DONE
T: retry
*DONE
E:
