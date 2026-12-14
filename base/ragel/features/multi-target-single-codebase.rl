/* One shared Ragel machine compiled to C (`ragel -C`), Go (`ragel -Z`), or Java (`ragel -J`) */
%%{
  machine greet_shared;
  identifier = [A-Za-z]+;
  main := identifier %on_greet;
}%%
