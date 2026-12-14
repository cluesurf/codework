mp def squareSum (a : Int64) (b : Int64) : Int64 :=
  a * a + b * b

-- Pure signature excludes IO and global state; side effects are rejected statically
#eval squareSum 3 4 -- 25
