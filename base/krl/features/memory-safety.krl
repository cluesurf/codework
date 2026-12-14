; Safe managed frame slot access prevents dangling pointers or raw aliasing
[NumberSeries UNIT Basic
  <values (a Sequence of Integer)>]

[SampleSeries UNIT Individual
  <SELF (a NumberSeries with values = (QUOTE (4 6 10)))>]

(DEFINEQ
  (sumValues (items)
    (COND ((NULL items) 0)
          (T (IPLUS (CAR items) (sumValues (CDR items)))))))

(SETQ total (sumValues (GETVALUE 'SampleSeries 'values)))
(SETVALUE 'SampleSeries 'values (APPEND (GETVALUE 'SampleSeries 'values) (QUOTE (5))))
(LIST total (GETVALUE 'SampleSeries 'values)) ; => (20 (4 6 10 5))
