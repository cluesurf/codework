sequence log = {}

procedure on_drop(object buffer)
    log = append(log, buffer[1])
end procedure

integer drop_id = routine_id("on_drop")
object first = delete_routine({"alpha"}, drop_id)
object second = first
first = 0
printf(1, "After clearing first: %d\n", {length(log)})
second = 0
printf(1, "After clearing second: %s\n", {log[1]})
