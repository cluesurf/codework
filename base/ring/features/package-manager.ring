// RingPM package.ring manifest (run via: ringpm install / ringpm run hello-demo)
aPackageInfo = [
    :name = "hello-demo",
    :description = "Minimal Ring package manifest",
    :version = "1.0.0",
    :files = [
        "main.ring"
    ]
]
see aPackageInfo[:name] + nl
