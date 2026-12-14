define(CLEANUP, 900)

integer function process(ok1, ok2)
integer ok1, ok2, status
status = 0
if (ok1 == 0)
  goto CLEANUP
if (ok2 == 0)
  goto CLEANUP
status = 1
CLEANUP  continue
return(status)
end
