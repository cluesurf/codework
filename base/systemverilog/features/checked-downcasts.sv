module checked_downcasts;
    class Value;
    endclass

    class StringValue extends Value;
        string text;
        function new(string value);
            text = value;
        endfunction
    endclass

    class IntValue extends Value;
        int number;
        function new(int value);
            number = value;
        endfunction
    endclass

    function automatic int string_length_or_minus_one(Value value);
        StringValue narrowed;
        if ($cast(narrowed, value)) begin
            return narrowed.text.len();
        end
        return -1;
    endfunction

    initial begin
        automatic StringValue greeting = new("hello");
        automatic IntValue answer = new(42);
        $display("%0d", string_length_or_minus_one(greeting));
        $display("%0d", string_length_or_minus_one(answer));
    end
endmodule
