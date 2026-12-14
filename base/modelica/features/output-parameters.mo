package PortParser
  function tryParsePort
    input String text;
    output Boolean ok;
    output Integer port;
  protected
    Integer len = Modelica.Utilities.Strings.length(text);
    Integer d;
  algorithm
    ok := len > 0;
    port := 0;
    for i in 1:len loop
      d := Modelica.Utilities.Strings.find("0123456789",
        Modelica.Utilities.Strings.substring(text, i, i)) - 1;
      if d < 0 then ok := false; port := 0; return; end if;
      port := port * 10 + d;
    end for;
  end tryParsePort;

  model Check
    Boolean ok1, ok2;
    Integer p1, p2;
  algorithm
    (ok1, p1) := tryParsePort("8080");
    (ok2, p2) := tryParsePort("abc");
  end Check;
end PortParser;
