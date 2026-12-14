# cython: language_level=3

cpdef int lookup_port(str service):
    cdef dict ports = {
        "http": 80,
        "https": 443,
        "ssh": 22,
    }
    return ports[service]


print(lookup_port("https"))
print(lookup_port("ssh"))
