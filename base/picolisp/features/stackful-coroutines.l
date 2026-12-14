# Stackful coroutine yielding from a nested helper function
(de emitValues ()
   (yield "first")
   (yield "second")
   "done" )

(de nextStep ()
   (co 'demo (emitValues)) )

(prinl (nextStep) " " (nextStep) " " (nextStep))
(bye)
