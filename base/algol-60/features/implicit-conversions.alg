begin
  real procedure walkDistance(d);
    value d; real d;
    walkDistance := d;

  comment integer 5 widens implicitly to real parameter d ;
  outreal(1, walkDistance(5));
  outstring(1, "m")
end
