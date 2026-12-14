Bit#(8) binVal = 8'b00101010;
Bit#(8) octVal = 8'o52;
Bit#(8) hexVal = 8'h2A;
Bool allEqual = (binVal == 42) && (octVal == 42) && (hexVal == 42);
