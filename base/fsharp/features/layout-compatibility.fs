open System.Runtime.InteropServices

[<Struct; StructLayout(LayoutKind.Sequential, Pack = 1)>]
type PacketHeader =
    val mutable Tag: byte
    val mutable Flags: byte
    val mutable Length: uint16

let size = Marshal.SizeOf<PacketHeader>()
let tagOffset = Marshal.OffsetOf<PacketHeader>("Tag")
let flagsOffset = Marshal.OffsetOf<PacketHeader>("Flags")
let lengthOffset = Marshal.OffsetOf<PacketHeader>("Length")

printfn "size=%d offsets=(%O, %O, %O)" size tagOffset flagsOffset lengthOffset
