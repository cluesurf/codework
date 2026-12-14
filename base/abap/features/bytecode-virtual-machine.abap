" The ABAP compiler emits portable ABAP Load bytecode executed on the AS ABAP VM kernel.
REPORT z_bytecode_vm.

DATA(lv_message) = `Hello, Ada!`.
WRITE / lv_message.
