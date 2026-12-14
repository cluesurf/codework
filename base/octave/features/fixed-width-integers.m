small = int8(127);
port = uint16(65535);
counter = int64(1000000000000);

printf("int8=%dB uint16=%dB int64=%dB\n", ...
  sizeof(small), sizeof(port), sizeof(counter));
