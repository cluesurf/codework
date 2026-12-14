Imports System

Module Program
    Sub Main()
        Dim leftShift As Integer = 3 << 2
        Dim arithmeticRight As Integer = -16 >> 2
        Dim unsignedBits As UInteger = BitConverter.ToUInt32(BitConverter.GetBytes(-16), 0)
        Dim logicalRight As UInteger = unsignedBits >> 2
        Console.WriteLine($"{leftShift}, {arithmeticRight}, {logicalRight}")
    End Sub
End Module
