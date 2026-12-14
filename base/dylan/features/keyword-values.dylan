define function lookup-port () => (port :: <integer>)
  let config = make(<table>);
  config[host:] := "localhost";
  config[port:] := 8080;
  config[port:]
end function;

lookup-port(); // 8080
