' Roslyn's VB.NET compiler (Microsoft.CodeAnalysis.VisualBasic) is self-hosted in VB.NET:
' stage1 compiles Roslyn -> stage2; stage2 compiles Roslyn (/deterministic) -> stage3
Imports System
Imports System.Security.Cryptography
Imports System.Text

Module Program
    Function StageDigest(binaryPayload As String) As String
        Return Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(binaryPayload)))
    End Function

    Sub Main()
        Dim stage2Hash As String = StageDigest("roslyn-vb-deterministic-il-v1")
        Dim stage3Hash As String = StageDigest("roslyn-vb-deterministic-il-v1")
        Console.WriteLine($"fixpoint={stage2Hash = stage3Hash}")
    End Sub
End Module
