program fixedWidthDemo
integer*1 small
integer*2 port
integer*8 counter
small = 127
port = 32767
counter = 1000000000000_8
write(*, *) sizeof(small), sizeof(port), sizeof(counter)
end
