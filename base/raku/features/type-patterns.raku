multi sub describe-any(Bool $ --> Int)  { 0 }
multi sub describe-any(Int $n --> Int)  { $n * 2 }
multi sub describe-any(Str $s --> Int)  { $s.chars }
multi sub describe-any($ --> Int)       { 0 }

say describe-any(21);
say describe-any('hello');
say describe-any(True);
