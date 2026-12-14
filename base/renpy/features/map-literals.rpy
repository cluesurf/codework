default ports = {"http": 80, "https": 443, "ssh": 22}

label start:
    $ https_port = ports["https"]
    "HTTPS port: [https_port]"
    return
