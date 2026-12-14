# Host C API (<tcl.h>):
# Tcl_Interp *interp = Tcl_CreateInterp();
# Tcl_Eval(interp, "expr {6 * 7}");
# Tcl_GetIntFromObj(interp, Tcl_GetObjResult(interp), &result);
# Tcl_DeleteInterp(interp);

set child [interp create]
set result [$child eval {expr {6 * 7}}]
interp delete $child
puts $result
