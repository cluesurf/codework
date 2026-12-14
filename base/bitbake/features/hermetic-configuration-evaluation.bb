# BitBake scrubs ambient env vars and blocks network access outside do_fetch
SERVICE_HOST = "api.local"
SERVICE_PORT = "8080"
SERVICE_WORKERS = "4"

# Explicitly forbid network access during configuration evaluation
do_eval_config[network] = "0"

python do_eval_config() {
    serviceConfig = {
        "host": d.getVar("SERVICE_HOST"),
        "port": int(d.getVar("SERVICE_PORT")),
        "workers": int(d.getVar("SERVICE_WORKERS")),
    }
    assert serviceConfig == {
        "host": "api.local",
        "port": 8080,
        "workers": 4,
    }
    bb.note(f"hermetic config: {serviceConfig}")
}
addtask eval_config
