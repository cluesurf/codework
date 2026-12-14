module default_arguments;
    function automatic string greet(string name, string punctuation = "!");
        return {"Hello, ", name, punctuation};
    endfunction

    initial begin
        $display("%s", greet("Ada"));
        $display("%s", greet("Ada", "?"));
    end
endmodule
