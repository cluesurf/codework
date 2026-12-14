  PROGRAM
  MAP
  END
SecretCounter CLASS,TYPE
count           LONG,PRIVATE
Next            PROCEDURE(),LONG
              END
counter SecretCounter

  CODE
  MESSAGE(counter.Next() & ', ' & counter.Next())
  ! counter.count = 99 fails at compile time because count is PRIVATE

SecretCounter.Next PROCEDURE()
  CODE
  SELF.count += 1
  RETURN SELF.count
