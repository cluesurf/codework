; Host C embedding via the CLIPS 6.4 C API (#include "clips.h"):
;   Environment *env = CreateEnvironment();
;   CLIPSValue out;
;   Eval(env, "(* 6 7)", &out);
;   long long result = out.integerValue->contents; /* 42 */
;   DestroyEnvironment(env);

(deffunction host-run-script (?source)
  (eval ?source))

(printout t (host-run-script "(* 6 7)") crlf)
