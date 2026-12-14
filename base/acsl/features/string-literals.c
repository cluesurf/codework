/*@ assigns \nothing;
  @ ensures \result == '\n';
  @*/
char check_greeting(void) {
  const char *greeting = "Hello, \"world\"\n";
  //@ assert greeting[7] == '"' && greeting[14] == '\n';
  return greeting[14];
}
