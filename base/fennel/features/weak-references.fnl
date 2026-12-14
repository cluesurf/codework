(local weak-box (setmetatable {} {:__mode "v"}))

(fn upgrade [box]
  box.target)

(var strong-node {:label "cache"})
(tset weak-box :target strong-node)
(print (. (upgrade weak-box) :label))

(set strong-node nil)
(collectgarbage "collect")
(print (upgrade weak-box))
