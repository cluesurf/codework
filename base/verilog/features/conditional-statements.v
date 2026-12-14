module sign_logger;
    reg [31:0] log_entry;

    task record_sign(input integer n);
        begin
            if (n > 0)
                log_entry = "pos";
            else if (n == 0)
                log_entry = "zero";
            else
                log_entry = "neg";
        end
    endtask

    initial begin
        record_sign(-5);
        $display("%0s", log_entry); // neg
    end
endmodule
