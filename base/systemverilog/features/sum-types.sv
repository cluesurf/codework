module sum_types;
    typedef struct {
        real width;
        real height;
    } rectangle_t;

    typedef union tagged {
        real        Circle;
        rectangle_t Rectangle;
    } shape_t;

    function automatic real area(shape_t shape);
        case (shape) matches
            tagged Circle    .radius: return 3.141592653589793 * radius * radius;
            tagged Rectangle .box:    return box.width * box.height;
        endcase
    endfunction

    initial begin
        automatic shape_t circle = tagged Circle 2.0;
        automatic shape_t rectangle = tagged Rectangle '{3.0, 4.0};
        $display("circle=%0.5f rectangle=%0.1f", area(circle), area(rectangle));
    end
endmodule
