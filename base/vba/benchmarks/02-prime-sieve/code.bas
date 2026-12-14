Attribute VB_Name = "Code"
Option Explicit

Public Function SievePrimes(ByVal limit As Long) As String
    If limit < 2 Then
        SievePrimes = "0 0 0"
        Exit Function
    End If

    Dim isPrime() As Byte
    ReDim isPrime(0 To limit)

    Dim i As Long
    For i = 2 To limit
        isPrime(i) = 1
    Next i

    Dim p As Long
    Dim m As Long
    p = 2
    Do While CDbl(p) * CDbl(p) <= CDbl(limit)
        If isPrime(p) <> 0 Then
            m = p * p
            Do While m <= limit
                isPrime(m) = 0
                m = m + p
            Loop
        End If
        p = p + 1
    Loop

    Dim count As Long
    Dim lastPrime As Long
    Dim total As Variant
    total = CDec(0)

    For i = 2 To limit
        If isPrime(i) <> 0 Then
            count = count + 1
            lastPrime = i
            total = total + CDec(i)
        End If
    Next i

    SievePrimes = CStr(count) & " " & CStr(lastPrime) & " " & CStr(total)
End Function
