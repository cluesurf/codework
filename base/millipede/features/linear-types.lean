structure FileHandle where
  fd : UInt32

-- Linear resource token must be consumed exactly once by closeHandle
mp def closeHandle (handle : FileHandle) : UInt32 :=
  handle.fd

mp def withHandle (handle : FileHandle) : UInt32 := do
  let closedFd := closeHandle handle
  -- Reusing or dropping `handle` without closing fails linearity checking
  return closedFd
