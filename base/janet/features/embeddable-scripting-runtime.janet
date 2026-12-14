# Host C embedding via Janet's amalgamated single-header C API (<janet.h>):
#   janet_init();
#   JanetTable *environment = janet_core_env(NULL);
#   Janet output;
#   janet_dostring(environment, "(* 6 7)", "embedded", &output);
#   double answer = janet_unwrap_number(output); /* 42.0 */
#   janet_deinit();

(defn host-run-script [source]
  (def sandbox (make-env root-env))
  (def thunk (compile (parse source) sandbox))
  (thunk))

(print (host-run-script "(* 6 7)")) # 42
