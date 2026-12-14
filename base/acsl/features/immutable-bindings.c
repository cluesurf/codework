/*@ logic integer PORT = 8080;
  @ logic integer NEXT_PORT = (\let p = PORT; p + 1);
  @*/
/*@ assigns \nothing;
  @ ensures \result == 8081;
  @*/
int next_port_value(void) {
  const int port = 8080;
  const int next_port = port + 1;
  return next_port;
}
