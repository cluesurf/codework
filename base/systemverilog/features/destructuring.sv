module destructuring;
    typedef struct {
        int x;
        int y;
    } point_t;

    typedef struct {
        string name;
        int score;
    } entry_t;

    initial begin
        automatic point_t point = '{3, 4};
        automatic entry_t entry = '{"Ada", 42};
        int x;
        int y;
        string name;
        int score;
        '{x, y} = point;
        '{name, score} = entry;
        $display("x=%0d y=%0d name=%s score=%0d", x, y, name, score);
    end
endmodule
