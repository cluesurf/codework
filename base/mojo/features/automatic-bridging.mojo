from std.python import Python


fn bridged_length(text: String) raises -> Int:
    var builtins = Python.import_module("builtins")
    return Int(py=builtins.len(text))


fn bridged_upper(text: String) raises -> String:
    var builtins = Python.import_module("builtins")
    return String(builtins.str.upper(text))


fn main() raises:
    print(bridged_length("hello"))
    print(bridged_upper("hello"))
