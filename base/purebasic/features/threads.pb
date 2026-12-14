EnableExplicit

Structure SumJob
  a.i : b.i : c.i : result.i
EndStructure

Procedure Worker(*job.SumJob)
  *job\result = *job\a + *job\b + *job\c
EndProcedure

Define j1.SumJob, j2.SumJob
j1\a = 1 : j1\b = 2 : j1\c = 3
j2\a = 4 : j2\b = 5 : j2\c = 6

Define t1 = CreateThread(@Worker(), @j1)
Define t2 = CreateThread(@Worker(), @j2)
WaitThread(t1) : WaitThread(t2)
Debug j1\result + j2\result
