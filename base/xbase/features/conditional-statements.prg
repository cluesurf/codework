PROCEDURE RecordSign( n, aLog )
   IF n > 0
      AAdd( aLog, "pos" )
   ELSEIF n == 0
      AAdd( aLog, "zero" )
   ELSE
      AAdd( aLog, "neg" )
   ENDIF
   RETURN
