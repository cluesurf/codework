# C abstract types register a GC sweep callback in `JanetAbstractType.gc`:
#   static int release_handle(void *data, size_t length) { free(data); return 0; }
# In pure Janet, deterministic finalizers attach `:close` and pair with `with`.
(def cleanup-log @[])

(def resource-handle-proto
  @{:close (fn [self]
             (when (self :open)
               (put self :open false)
               (array/push cleanup-log "released")))})

(defn make-resource-handle [label]
  (table/setproto @{:label label :open true} resource-handle-proto))

(with [handle (make-resource-handle "socket")]
  (print (handle :label)))

(gccollect)
(pp cleanup-log) # @["released"]
