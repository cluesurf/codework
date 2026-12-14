type
  PacketFlags = object
    version {.bitsize: 3.}: uint8
    priority {.bitsize: 2.}: uint8
    active {.bitsize: 1.}: uint8

let flags = PacketFlags(version: 5, priority: 3, active: 1)
echo flags.version, " ", flags.priority, " ", flags.active
echo sizeof(PacketFlags)
