lib Wire
  struct PacketHeader
    tag : UInt8
    flags : UInt8
    length : UInt16
  end
end

puts sizeof(Wire::PacketHeader)
puts offsetof(Wire::PacketHeader, @tag)
puts offsetof(Wire::PacketHeader, @flags)
puts offsetof(Wire::PacketHeader, @length)
