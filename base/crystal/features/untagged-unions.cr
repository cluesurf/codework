lib Layout
  union FloatBits
    f : Float32
    bits : UInt32
  end
end

value = Layout::FloatBits.new
value.f = 1.0_f32

puts "0x#{value.bits.to_s(16).upcase}"
puts sizeof(Layout::FloatBits)
