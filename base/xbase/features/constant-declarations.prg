#define MAX_RETRIES 3

FUNCTION TotalAttempts( nExtra )
   RETURN MAX_RETRIES + nExtra

PROCEDURE Main()
   ? TotalAttempts( 2 )  // Prints 5
   RETURN
