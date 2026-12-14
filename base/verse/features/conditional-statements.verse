RecordSign(N : int, ExistingLog : []string) : []string =
    var Log : []string = ExistingLog
    if (N > 0):
        set Log += array{"pos"}
    else if (N = 0):
        set Log += array{"zero"}
    else:
        set Log += array{"neg"}
    Log

RunRecordSign() : tuple([]string, []string, []string) =
    (RecordSign(4, array{}), RecordSign(0, array{}), RecordSign(-9, array{}))
