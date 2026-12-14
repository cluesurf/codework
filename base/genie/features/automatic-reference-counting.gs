[indent=4]
uses Gee

class TrackedBuffer : Object
    _label : string
    _log : list of string
    construct (label : string, log : list of string)
        _label = label
        _log = log
    final
        _log.add (_label)

init
    var log = new list of string
    first : TrackedBuffer? = new TrackedBuffer ("alpha", log)
    second : TrackedBuffer? = first
    first = null
    assert (log.size == 0)
    second = null
    print ("reclaimed=%s", string.joinv (",", log.to_array ()))
