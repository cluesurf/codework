module type_aliases;
    typedef real point_2d_t [2];

    function automatic real abs_real(real value);
        return (value < 0.0) ? -value : value;
    endfunction

    function automatic real manhattan(point_2d_t point);
        return abs_real(point[0]) + abs_real(point[1]);
    endfunction

    initial begin
        automatic real plain_pair [2] = '{3.0, 4.0};
        $display("%0.1f", manhattan(plain_pair));
    end
endmodule
