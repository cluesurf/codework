module membership_tests;
    function automatic bit is_allowed_role(string role);
        string allowed[$] = '{"admin", "editor", "viewer"};
        return (role inside {allowed});
    endfunction

    initial begin
        $display("editor=%0b guest=%0b",
                 is_allowed_role("editor"),
                 is_allowed_role("guest"));
    end
endmodule
