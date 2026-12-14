⍝ Branch arrow (→label) transfers control directly to a shared cleanup label.
∇ result ← Process flags ;ok1;ok2;status
  (ok1 ok2) ← flags
  status ← 'ok'
  :If ~ok1
    status ← 'err1'
    →cleanup
  :EndIf
  :If ~ok2
    status ← 'err2'
    →cleanup
  :EndIf
cleanup:
  result ← status, '+cleaned'
∇

r1 ← Process 1 1   ⍝ 'ok+cleaned'
r2 ← Process 0 1   ⍝ 'err1+cleaned'
