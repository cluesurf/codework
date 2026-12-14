module private_fields;
    class SecretCounter;
        local int count = 0;

        function int next();
            count++;
            return count;
        endfunction
    endclass

    initial begin
        automatic SecretCounter counter = new();
        $display("%0d %0d", counter.next(), counter.next());
        // Accessing counter.count outside SecretCounter is a compile error.
    end
endmodule
