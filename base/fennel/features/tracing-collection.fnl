(local weak-probe (setmetatable {} {:__mode "v"}))

(local head
  {:value "head"
   :next {:value "middle"
          :next {:value "tail"}}})

(do
  (local orphan-a {:value "a"})
  (local orphan-b {:value "b" :peer orphan-a})
  (tset orphan-a :peer orphan-b)
  (tset weak-probe :a orphan-a)
  (tset weak-probe :b orphan-b))

(collectgarbage "collect")
(print head.next.next.value)
(print weak-probe.a weak-probe.b)
