record TrackedBuffer
  label: String
  on_drop: fn(String) -> Unit
end

cell main() -> list[String]
  let mut log: list[String] = []
  let mut first: TrackedBuffer? = TrackedBuffer(
    label: "alpha",
    on_drop: fn(name: String) -> Unit => log = append(log, name)
  )
  let mut second: TrackedBuffer? = first
  first = null   # refcount drops 2 -> 1, buffer stays alive
  second = null  # refcount drops 1 -> 0, deinitializer logs "alpha"
  return log
end
