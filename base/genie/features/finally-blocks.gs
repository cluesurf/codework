[indent=4]
uses Gee

exception TaskError
    FAILED

def run_with_cleanup (should_fail : bool, log : list of string) raises TaskError
    try
        log.add ("open")
        if should_fail
            raise new TaskError.FAILED ("boom")
    finally
        log.add ("closed")

init
    var log = new list of string
    try
        run_with_cleanup (true, log)
    except err : TaskError
        pass
    print ("%s", string.joinv (", ", log.to_array ()))
