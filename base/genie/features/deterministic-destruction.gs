[indent=4]
uses Gee

class ScopeGuard : Object
    _name : string
    _log : list of string
    construct (name : string, log : list of string)
        _name = name
        _log = log
    final
        _log.add ("drop:" + _name)

init
    var log = new list of string
    if true
        var outer = new ScopeGuard ("outer", log)
        if true
            var inner = new ScopeGuard ("inner", log)
    print ("%s", string.joinv (", ", log.to_array ()))
