# Index macro Unless! expands hygienically to execute its operand only when condition is 0.
Unless! ← ⨬(^0|∘)

AfterFalse ← Unless!(◌99) 0 0
AfterTrue ← Unless!(◌0) 1 AfterFalse

⍤ "first call sets 99" =99 AfterFalse
⍤ "second call leaves 99 unchanged" =99 AfterTrue
&p [AfterFalse AfterTrue]
