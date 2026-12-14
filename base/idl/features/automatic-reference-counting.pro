PRO TrackedBuffer__define
  COMPILE_OPT idl2
  void = { TrackedBuffer, label: '', log: OBJ_NEW() }
END

FUNCTION TrackedBuffer::Init, label, log
  COMPILE_OPT idl2
  self.label = label
  self.log = log
  RETURN, 1
END

PRO TrackedBuffer::Cleanup
  COMPILE_OPT idl2
  self.log.Add, 'deinit:' + self.label
END

log = LIST()
first = OBJ_NEW('TrackedBuffer', 'alpha', log)
second = first
first = !NULL
PRINT, log.Count() ; Still 0 while second holds a reference.
second = !NULL
PRINT, log.ToArray() ; ['deinit:alpha'] immediately on refcount 0.
END
