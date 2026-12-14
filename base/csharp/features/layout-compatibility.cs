using System;
using System.Runtime.InteropServices;

Console.WriteLine($"size={Marshal.SizeOf<PacketHeader>()}");
Console.WriteLine($"tag={Marshal.OffsetOf<PacketHeader>(nameof(PacketHeader.Tag))}");
Console.WriteLine($"flags={Marshal.OffsetOf<PacketHeader>(nameof(PacketHeader.Flags))}");
Console.WriteLine($"length={Marshal.OffsetOf<PacketHeader>(nameof(PacketHeader.Length))}");

[StructLayout(LayoutKind.Sequential)]
struct PacketHeader
{
    public byte Tag;
    public byte Flags;
    public ushort Length;
}
