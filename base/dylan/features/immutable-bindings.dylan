define constant $port :: <integer> = 8080;

define function next-port () => (result :: <integer>)
  // Assigning $port := 9090 is rejected because constants are immutable.
  let next = $port + 1;
  next
end function;

next-port(); // 8081
