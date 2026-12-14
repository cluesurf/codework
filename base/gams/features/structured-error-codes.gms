* GAMS emits stable numbered compiler diagnostics in the .lst log
* Example domain violation (Error $170) or unknown symbol (Error $140):
*   Scalar count / "abc" /;  --> **** $119 Number (primary) expected
Set i / a, b /;
Parameter validCount(i) / a 1, b 2 /;
Display validCount;
