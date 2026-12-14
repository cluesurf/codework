defineReplace(platform_sep) {
    win32 {
        return("\\")
    }
    unix {
        return("/")
    }
}

win32 {
    DEFINES += PLATFORM_SEP=\\\"\\\\\\\"
    SOURCES += src/path_win.cpp
} else:unix {
    DEFINES += PLATFORM_SEP=\\\"/\\\"
    SOURCES += src/path_unix.cpp
}

message("sep=$$platform_sep()")
