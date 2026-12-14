Class SecretCounter
  Private Property mCount As Integer = 0

  // Next is a reserved loop keyword in Xojo
  Public Function NextCount() As Integer
    mCount = mCount + 1
    Return mCount
  End Function
End Class

Function TestSecretCounter() As Boolean
  Var counter As New SecretCounter
  // Direct access to counter.mCount fails outside SecretCounter
  Return (counter.NextCount() = 1) And (counter.NextCount() = 2)
End Function
