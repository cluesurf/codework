"Proxy forwards unrecognized messages to its inner worker object"
(| parent* = traits oddball.
   worker = (| compute: x = ( x * 10 ) |).
   proxy = (|
       target = worker.
       undefinedSelector: sel Type: t Delegatee: d MethodHolder: mh Arguments: args = (
           sel sendTo: target WithArguments: args
       ).
   |).
   demo = ( proxy compute: 4 ).
|)
