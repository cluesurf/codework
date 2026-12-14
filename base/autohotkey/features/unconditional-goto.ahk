#Requires AutoHotkey v2.0

Process(ok1, ok2, log) {
    if !ok1 {
        goto cleanup
    }
    log.Push("step1")
    if !ok2 {
        goto cleanup
    }
    log.Push("step2")
cleanup:
    log.Push("cleanup")
}

events := []
Process(true, false, events) ; ["step1", "cleanup"]
