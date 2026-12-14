# Starlark omits clock, filesystem, and network APIs so evaluation is purely hermetic.
def eval_config(host = "api.local", port = 8080, workers = 4):
    return {
        "host": host,
        "port": port,
        "workers": workers,
    }

SERVICE_CONFIG = eval_config()
print(SERVICE_CONFIG)  # {"host": "api.local", "port": 8080, "workers": 4}
