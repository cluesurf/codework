% Explicit fixed-width integer constructors guarantee exact platform byte widths
small = int8(127);
port = uint16(65535);
counter = int64(1000000000000);

smallBytes = numel(typecast(small, "uint8"));
portBytes = numel(typecast(port, "uint8"));
counterBytes = numel(typecast(counter, "uint8"));

assert(smallBytes == 1 && small == intmax("int8"));
assert(portBytes == 2 && port == intmax("uint16"));
assert(counterBytes == 8 && counter == int64(1000000000000));
