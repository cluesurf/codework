module constructors;
    class Rectangle;
        int width;
        int height;
        int area;

        function new(int w, int h);
            if (w <= 0 || h <= 0) begin
                $fatal(1, "dimensions must be positive");
            end
            width = w;
            height = h;
            area = w * h;
        endfunction
    endclass

    initial begin
        automatic Rectangle rectangle = new(3, 6);
        $display("w=%0d h=%0d area=%0d",
                 rectangle.width, rectangle.height, rectangle.area);
        // Constructing new(-1, 4) terminates with an initialization error.
    end
endmodule
