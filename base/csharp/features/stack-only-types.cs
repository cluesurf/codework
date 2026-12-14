using System;

ReadOnlySpan<byte> bytes = stackalloc byte[] { 1, 2, 3 };
var cursor = new ByteCursor(bytes);
cursor.Advance();
Console.WriteLine(cursor.Current);
// Compile-time error CS0029: object boxed = cursor;

ref struct ByteCursor(ReadOnlySpan<byte> buffer)
{
    private int _index;
    public byte Current => buffer[_index];
    public void Advance() => _index++;
}
