def makeApp(platform) {
    return def app {
        to makeGreeter() {
            return def greeter {
                to greet(name :String) {
                    def now := platform.clock().now()
                    platform.io().println(`[$now] Hello, $name`)
                }
            }
        }
    }
}

def mockPlatform {
    to clock() { return def _ { to now() { return "12:00" } } }
    to io() { return def _ { to println(msg) { println(msg) } } }
}
makeApp(mockPlatform).makeGreeter().greet("Ada")
