"VM invokes undefinedSelector:Type:Delegatee:MethodHolder:Arguments: on misses"
(| parent* = traits oddball.
   dynamicProxy = (|
       undefinedSelector: sel Type: t Delegatee: d MethodHolder: mh Arguments: args = (
           'called:', sel, '(', (args first printString), ')'
       ).
   |).
   demo = ( dynamicProxy fetchUser: 42 ).
|)
