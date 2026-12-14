from std.python import Python


fn format_row(label: String, value: Float64) raises -> String:
    var py_format = Python.import_module("builtins").format
    var left = String(py_format(label, "<6"))
    var right = String(py_format(value, ".2f"))
    return left + "=" + right


fn main() raises:
    print(format_row("pi", 3.14159))
    print(format_row("e", 2.71828))
