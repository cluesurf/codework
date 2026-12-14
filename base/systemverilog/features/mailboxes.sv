module mailboxes;
    typedef struct {
        string tag;
        int    value;
    } message_t;

    initial begin
        mailbox #(message_t) inbox;
        int drained[$];
        message_t item;
        inbox = new();
        inbox.put('{"first", 1});
        inbox.put('{"second", 2});
        inbox.put('{"third", 3});
        while (inbox.try_get(item) > 0) begin
            drained.push_back(item.value);
        end
        $display("%p", drained);
    end
endmodule
