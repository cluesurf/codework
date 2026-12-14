-- Compile and execute standalone binary starting at `entry main`:
--   futhark c designated-entry-point.fut -o ready
--   ./ready
entry main : []u8 =
  "ready"
