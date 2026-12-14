// SystemVerilog simulators automatically reclaim unreachable class graphs;
// a tracked pool demonstrates explicit mark-and-sweep tracing and weak refs.
module tracing_collection;
    class Node;
        string value;
        Node   next;
        bit    marked;
        function new(string text);
            value = text;
        endfunction
    endclass

    Node pool[$];

    function automatic Node alloc_node(string text);
        Node node = new(text);
        pool.push_back(node);
        return node;
    endfunction

    task automatic collect(Node active_head);
        Node cursor = active_head;
        foreach (pool[index]) if (pool[index] != null) pool[index].marked = 1'b0;
        while (cursor != null && !cursor.marked) begin
            cursor.marked = 1'b1;
            cursor = cursor.next;
        end
        foreach (pool[index]) if (pool[index] != null && !pool[index].marked) pool[index] = null;
    endtask

    initial begin
        Node head, middle, tail, orphan_a, orphan_b;
        head = alloc_node("head");
        middle = alloc_node("middle");
        tail = alloc_node("tail");
        orphan_a = alloc_node("orphanA");
        orphan_b = alloc_node("orphanB");
        head.next = middle;
        middle.next = tail;
        orphan_a.next = orphan_b;
        orphan_b.next = orphan_a;
        orphan_a = null;
        orphan_b = null;
        collect(head);
        $display("tail=%s orphanA_cleared=%0b orphanB_cleared=%0b",
                 head.next.next.value, pool[3] == null, pool[4] == null);
    end
endmodule
