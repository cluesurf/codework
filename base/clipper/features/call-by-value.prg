FUNCTION AddTenLocally( nAmount )
   nAmount := nAmount + 10
   RETURN nAmount

PROCEDURE Main()
   LOCAL nPrice := 50
   LOCAL nResult := AddTenLocally( nPrice )
   ? nResult, nPrice // 60 50
   RETURN
