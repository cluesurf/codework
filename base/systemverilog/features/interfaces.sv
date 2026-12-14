module interfaces;
    interface class Greeter;
        pure virtual function string greet(string name);
    endclass

    class FriendlyGreeter implements Greeter;
        virtual function string greet(string name);
            return {"Hello, ", name, "!"};
        endfunction
    endclass

    initial begin
        automatic FriendlyGreeter concrete = new();
        automatic Greeter greeter = concrete;
        $display("%s", greeter.greet("Ada"));
    end
endmodule
