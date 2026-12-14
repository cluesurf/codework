from std.sys import CompilationTarget


fn platform_sep() -> String:
    comptime if CompilationTarget.is_windows():
        return "\\"
    else:
        return "/"


fn main():
    print(platform_sep())
