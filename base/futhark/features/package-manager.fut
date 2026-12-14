-- Package manifest in `futhark.pkg` managed by `futhark pkg`:
--   package github.com/example/hello-demo
--   require {
--   }
-- Sync dependencies and build with:
--   futhark pkg sync
--   futhark c package-manager.fut -o hello-demo
entry main : []u8 =
  "hello-demo built cleanly"
