#version 3.7;
#declare BookId = "b1";
#declare BookTitle = "Signals";
#declare Catalog = union {
  union {
    box { <-1, -0.5, -0.2>, <1, 0.5, 0.2> }
    pigment { color rgb <0.3, 0.5, 0.8> }
  }
};
#debug concat("id=", BookId, " title=", BookTitle, "\n")
