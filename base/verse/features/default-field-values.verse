server_options := struct:
    Host : string = "localhost"
    Port : int = 8080
    Tls : logic = false

BuildOptions() : server_options =
    # Omitted fields inherit their declared default values.
    server_options{Port := 9000}
