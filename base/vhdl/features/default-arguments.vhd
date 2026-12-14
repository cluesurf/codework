package default_arguments_demo is
    function greet(name : string; punctuation : string := "!") return string;
    constant excited : string;
    constant curious : string;
end package default_arguments_demo;

package body default_arguments_demo is
    function greet(name : string; punctuation : string := "!") return string is
    begin
        return "Hello, " & name & punctuation;
    end function greet;

    constant excited : string := greet("Ada");
    constant curious : string := greet("Ada", "?");
end package body default_arguments_demo;
