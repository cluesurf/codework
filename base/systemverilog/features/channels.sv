module channels;
    initial begin
        mailbox #(int) channel;
        int received;
        channel = new(1);
        fork
            begin
                channel.put(21);
            end
            begin
                channel.get(received);
                $display("doubled = %0d", received * 2);
            end
        join
    end
endmodule
