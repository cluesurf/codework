-- Run inline test blocks directly with:
--   futhark test built-in-test-blocks.fut

-- ==
-- entry: add
-- input { 2i64 3i64 }
-- output { 5i64 }
-- input { -4i64 9i64 }
-- output { 5i64 }
entry add (a: i64) (b: i64) : i64 =
  a + b
