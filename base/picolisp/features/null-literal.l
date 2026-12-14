# NIL represents the absent value cleanly
(de displayName (Nickname)
   (if Nickname Nickname "guest") )

(let Nickname NIL
   (prinl (displayName Nickname))
   (prinl (displayName "Ada")) )
(bye)
