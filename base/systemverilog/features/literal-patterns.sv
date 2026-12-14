module literal_patterns;
    function automatic string http_label(int code);
        case (code)
            200:     return "ok";
            404:     return "not_found";
            500:     return "server_error";
            default: return "other";
        endcase
    endfunction

    initial begin
        $display("%s %s %s", http_label(200), http_label(404), http_label(418));
    end
endmodule
