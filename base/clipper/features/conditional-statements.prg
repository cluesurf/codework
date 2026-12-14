PROCEDURE RecordSign( n, aLog )
   IF n > 0
      AAdd( aLog, "pos" )
   ELSEIF n == 0
      AAdd( aLog, "zero" )
   ELSE
      AAdd( aLog, "neg" )
   ENDIF
   RETURN

PROCEDURE Main()
   LOCAL aLog := {}
   RecordSign( 4, aLog )
   RecordSign( 0, aLog )
   RecordSign( -2, aLog )
   ? aLog[ 1 ], aLog[ 2 ], aLog[ 3 ]
   RETURN
