type
  SaveResult = object
    ok: bool
    error: string

proc saveRecord(id: int): SaveResult =
  if id > 0: SaveResult(ok: true, error: "")
  else: SaveResult(ok: false, error: "invalid id")

# A bare `saveRecord(1)` is a compile-time error in Nim unless bound or `discard`ed.
let status = saveRecord(1)
echo status
