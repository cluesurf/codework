small::Int8 = 127
port::UInt16 = 65535
counter::Int64 = 1_000_000_000_000

println("Int8: value=$small, bytes=$(sizeof(small)), max=$(typemax(Int8))")
println("UInt16: value=$port, bytes=$(sizeof(port)), max=$(typemax(UInt16))")
println("Int64: value=$counter, bytes=$(sizeof(counter))")
