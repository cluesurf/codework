[indent=4]

init
    small : int8 = 127
    port : uint16 = 65535
    counter : int64 = 1000000000000
    print ("%d (%zuB)", small, sizeof (int8))
    print ("%u (%zuB)", port, sizeof (uint16))
    print ("%" + int64.FORMAT + " (%zuB)", counter, sizeof (int64))
