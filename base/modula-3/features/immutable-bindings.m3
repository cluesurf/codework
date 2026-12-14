MODULE ImmutableBindings;

CONST
  Port = 8080;

PROCEDURE NextPort (READONLY currentPort: INTEGER): INTEGER =
BEGIN
  (* Attempting `currentPort := 9090;` or `Port := 9090;` is a compile-time error. *)
  RETURN currentPort + 1;
END NextPort;

BEGIN
  EVAL NextPort (Port);
END ImmutableBindings.
