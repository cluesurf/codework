STAGES = {
    "compile": {
        "name": "compile",
        "depends_on": [],
        "inputs": ["src/main.c", "src/config.h"],
        "outputs": ["build/app.bin"],
        "command": "cc -O2 -o build/app.bin src/main.c",
    },
    "test": {
        "name": "test",
        "depends_on": ["compile"],
        "inputs": ["build/app.bin", "tests/suite.json"],
        "outputs": ["build/test-report.json"],
        "command": "./build/app.bin --self-test tests/suite.json > build/test-report.json",
    },
    "package": {
        "name": "package",
        "depends_on": ["compile", "test"],
        "inputs": ["build/app.bin", "build/test-report.json"],
        "outputs": ["dist/service-1.0.0.tar.gz"],
        "command": "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json",
    },
}

def resolve_order(stages):
    remaining = sorted(stages.keys())
    order = []

    for _ in range(len(stages)):
        progressed = False
        next_remaining = []
        for name in remaining:
            deps = stages[name]["depends_on"]
            ready = True
            for dep in deps:
                if dep not in order:
                    ready = False
            if ready:
                order.append(name)
                progressed = True
            else:
                next_remaining.append(name)
        remaining = next_remaining
        if not remaining:
            break
        if not progressed:
            fail("cycle detected in build DAG")

    return order
