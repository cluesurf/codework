' Sieve of Eratosthenes in structured BASIC (FreeBASIC)

Type SieveResult
    primeCount As LongInt
    lastPrime As LongInt
    primeSum As LongInt
End Type

Function SievePrimes(ByVal limit As Long) As SieveResult
    Dim As SieveResult result
    result.primeCount = 0
    result.lastPrime = 0
    result.primeSum = 0
    If limit < 2 Then Return result

    Dim isPrime() As UByte
    ReDim isPrime(0 To limit)
    For i As Long = 2 To limit
        isPrime(i) = 1
    Next

    Dim As LongInt p = 2
    Do While p * p <= limit
        If isPrime(p) <> 0 Then
            Dim As LongInt m = p * p
            Do While m <= limit
                isPrime(m) = 0
                m += p
            Loop
        End If
        p += 1
    Loop

    For n As Long = 2 To limit
        If isPrime(n) <> 0 Then
            result.primeCount += 1
            result.lastPrime = n
            result.primeSum += n
        End If
    Next

    Return result
End Function
