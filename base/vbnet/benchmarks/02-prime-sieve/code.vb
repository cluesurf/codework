Option Strict On
Option Explicit On

Public Module Code
    Public Function SievePrimes(limit As Integer) As (Count As Long, LastPrime As Long, Total As Long)
        If limit < 2 Then
            Return (0L, 0L, 0L)
        End If

        Dim isPrime(limit) As Byte
        For i As Integer = 2 To limit
            isPrime(i) = 1
        Next

        Dim p As Long = 2L
        While p * p <= limit
            If isPrime(CInt(p)) <> 0 Then
                Dim m As Long = p * p
                While m <= limit
                    isPrime(CInt(m)) = 0
                    m += p
                End While
            End If
            p += 1L
        End While

        Dim count As Long = 0L
        Dim lastPrime As Long = 0L
        Dim total As Long = 0L
        For n As Integer = 2 To limit
            If isPrime(n) <> 0 Then
                count += 1L
                lastPrime = n
                total += n
            End If
        Next

        Return (count, lastPrime, total)
    End Function
End Module
