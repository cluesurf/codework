Imports System
Imports System.Runtime.InteropServices

Module Program
    Sub Main()
        Dim small As SByte = 127
        Dim port As UShort = 65535US
        Dim counter As Long = 1_000_000_000_000L
        Console.WriteLine($"SByte={Marshal.SizeOf(small)}B ({small})")
        Console.WriteLine($"UShort={Marshal.SizeOf(port)}B ({port})")
        Console.WriteLine($"Long={Marshal.SizeOf(counter)}B ({counter})")
    End Sub
End Module
