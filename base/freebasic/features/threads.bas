Type SliceSum
    values(0 To 2) As Integer
    total As Integer
End Type

Sub sumWorker(ByVal raw As Any Ptr)
    Dim As SliceSum Ptr job = Cast(SliceSum Ptr, raw)
    job->total = job->values(0) + job->values(1) + job->values(2)
End Sub

Dim As SliceSum a = Type({1, 2, 3}, 0)
Dim As SliceSum b = Type({4, 5, 6}, 0)
Dim As Any Ptr t1 = ThreadCreate(@sumWorker, @a)
Dim As Any Ptr t2 = ThreadCreate(@sumWorker, @b)
ThreadWait(t1): ThreadWait(t2)
Print a.total + b.total
