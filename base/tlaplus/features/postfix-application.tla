---- MODULE PostfixApplication ----
EXTENDS Integers, Sequences

s^+ == Append(SubSeq(s, 1, Len(s) - 2), s[Len(s) - 1] + s[Len(s)])
s^* == Append(SubSeq(s, 1, Len(s) - 2), s[Len(s) - 1] * s[Len(s)])

ComputeScaled == ((<<5, 3, 4>>)^+)^*
====
