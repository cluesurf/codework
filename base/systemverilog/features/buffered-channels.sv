module buffered_channels;
    initial begin
        mailbox #(int) channel;
        int first;
        int second;
        channel = new(2);
        channel.put(10);
        channel.put(20);
        channel.get(first);
        channel.get(second);
        $display("[%0d, %0d]", first, second);
    end
endmodule
