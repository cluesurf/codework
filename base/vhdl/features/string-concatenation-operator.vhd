package string_concat_demo is
    constant first     : string := "Ada";
    constant last      : string := "Lovelace";
    constant full_name : string := first & " " & last;
    constant version   : string := "v" & "2";
end package string_concat_demo;
