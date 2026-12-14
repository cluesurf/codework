include std/types.e

boolean is_ready = TRUE
boolean has_error = FALSE

boolean ok = is_ready and (not has_error)
boolean bad = (not is_ready) or has_error
printf(1, "ok=%d bad=%d\n", {ok, bad})
