using System;
using System.Runtime.InteropServices;

unsafe
{
    string text = "abc";
    fixed (char* pinned = text)
    {
        // Reassigning 'pinned' is rejected at compile time (CS1656: fixed variable).
        string readBack = new string(pinned, 0, text.Length);
        Console.WriteLine($"{readBack} (pinned)");
    }

    byte[] buffer = [97, 98, 99];
    GCHandle handle = GCHandle.Alloc(buffer, GCHandleType.Pinned);
    try
    {
        nint address = handle.AddrOfPinnedObject();
        Console.WriteLine((char)Marshal.ReadByte(address));
    }
    finally
    {
        handle.Free();
    }
}
