begin
  comment MARST transpiles ALGOL 60 source directly into portable C code ;
  procedure greet(name);
    string name;
  begin
    outstring(1, "Hello, ");
    outstring(1, name);
    outstring(1, "!\n")
  end;
  greet("Ada")
end
