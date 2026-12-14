module bitstring_construction;
    function automatic logic [15:0] pack_header(
        logic [3:0] version,
        logic [3:0] flags,
        logic [7:0] length
    );
        return {version, flags, length};
    endfunction

    initial begin
        logic [15:0] header;
        header = pack_header(4'd6, 4'd3, 8'd42);
        $display("bytes=[%0d, %0d] bits=%0d", header[15:8], header[7:0], $bits(header));
    end
endmodule
