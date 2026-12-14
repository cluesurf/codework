module abstract_methods;
    virtual class Shape;
        pure virtual function real area();

        function string summary();
            return $sformatf("area=%0.1f", area());
        endfunction
    endclass

    class Rectangle extends Shape;
        real width;
        real height;

        function new(real w, real h);
            width = w;
            height = h;
        endfunction

        virtual function real area();
            return width * height;
        endfunction
    endclass

    initial begin
        // Instantiating virtual class Shape directly is a compile-time error.
        automatic Rectangle rectangle = new(4.0, 5.0);
        $display("%s", rectangle.summary());
    end
endmodule
