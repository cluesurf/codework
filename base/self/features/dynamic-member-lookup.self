"Redirect unary message sends into dictionary lookup via undefinedSelector:"
(| parent* = traits oddball.
   makeBag = (
       | entries = dictionary copyRemoveAll. |
       entries at: 'host' Put: 'localhost'.
       (|
           data = entries.
           undefinedSelector: sel Type: t Delegatee: d MethodHolder: mh Arguments: args = (
               data at: sel IfAbsent: [ nil ]
           ).
       |)
   ).
   demo = ( | bag = makeBag. | (list copyAddLast: bag host) addLast: bag missing ).
|)
