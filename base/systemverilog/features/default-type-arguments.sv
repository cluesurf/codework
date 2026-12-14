module default_type_arguments;
    class Container #(type T = string);
        T value;

        function new(T initial_value);
            value = initial_value;
        endfunction
    endclass

    initial begin
        automatic Container ready_box = new("ready");
        automatic Container #(int) answer_box = new(42);
        $display("%s %0d", ready_box.value, answer_box.value);
    end
endmodule
