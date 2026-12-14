// Counter.dcl: definition module signature hiding internal reset
definition module Counter

:: Counter
zero  :: Counter
inc   :: Counter -> Counter
value :: Counter -> Int

// Counter.icl: implementation module
implementation module Counter
import StdEnv
:: Counter = Counter Int
zero              = Counter 0
inc (Counter n)   = Counter (n + 1)
value (Counter n) = n
reset _           = Counter 0
