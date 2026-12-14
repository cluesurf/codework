Type PacketFlags Field = 1
    version As UByte : 3
    priority As UByte : 2
    active As UByte : 1
End Type

Dim As PacketFlags hdr
hdr.version = 5
hdr.priority = 3
hdr.active = 1
Print hdr.version, hdr.priority, hdr.active, SizeOf(PacketFlags)
