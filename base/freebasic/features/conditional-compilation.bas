Function platform_sep() As String
#ifdef __FB_WIN32__
    Return "\"
#else
    Return "/"
#endif
End Function

Print platform_sep()
