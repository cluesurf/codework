module clocked_sampling;
    logic clock = 1'b0;
    logic mask = 1'b0;
    int data_stream = 0;
    int held_value = 0;
    int sub_stream[$];

    always_ff @(posedge clock) begin
        if (mask) begin
            held_value <= data_stream;
        end
    end

    always @(posedge clock) begin
        if (mask) begin
            sub_stream.push_back(data_stream);
        end
    end

    initial begin
        automatic int samples[4] = '{10, 20, 30, 40};
        automatic logic masks[4] = '{1'b1, 1'b0, 1'b1, 1'b0};
        foreach (samples[index]) begin
            data_stream = samples[index];
            mask = masks[index];
            #5 clock = 1'b1;
            #5 clock = 1'b0;
        end
        $display("sub_stream=%p held=%0d", sub_stream, held_value);
    end
endmodule
