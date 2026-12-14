Imports System
Imports System.Runtime.InteropServices

Module Program
    Sub Main()
        ' VB.NET literal suffixes start at 16-bit (US/S); 1-byte Byte uses a typed binding.
        Dim small As Byte = 255
        Dim wide = 1000L
        Dim ratio = 0.5F
        Console.WriteLine(Marshal.SizeOf(small))
        Console.WriteLine(Marshal.SizeOf(wide))
        Console.WriteLine(Marshal.SizeOf(ratio))
    End Sub
End Module
