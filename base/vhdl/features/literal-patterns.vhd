package literal_patterns_demo is
    function http_label(code : integer) return string;
    constant status_200 : string;
    constant status_404 : string;
    constant status_418 : string;
end package literal_patterns_demo;

package body literal_patterns_demo is
    function http_label(code : integer) return string is
    begin
        case code is
            when 200    => return "ok";
            when 404    => return "not_found";
            when 500    => return "server_error";
            when others => return "other";
        end case;
    end function http_label;

    constant status_200 : string := http_label(200);
    constant status_404 : string := http_label(404);
    constant status_418 : string := http_label(418);
end package body literal_patterns_demo;
