# cython: language_level=3

cpdef str connect(str host, int port, bint tls):
    cdef str scheme = "https" if tls else "http"
    return f"{scheme}://{host}:{port}"


url = connect(tls=True, port=443, host="example.com")
print(url)
