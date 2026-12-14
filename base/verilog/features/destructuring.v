module destructuring_demo;
    reg [15:0] point;
    reg [31:0] pair;
    reg [7:0]  x, y, score;
    reg [23:0] name;

    initial begin
        point = {8'd3, 8'd4};
        pair  = {"Ada", 8'd42};
        {x, y}       = point;
        {name, score} = pair;
        $display("x=%0d y=%0d name=%0s score=%0d", x, y, name, score);
    end
endmodule
