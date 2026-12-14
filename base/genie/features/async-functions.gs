[indent=4]

def async fetch_greeting (name : string) : string
    Idle.add (fetch_greeting.callback)
    yield
    return "Hello, %s!".printf (name)

def async run_demo (loop : MainLoop)
    var message = yield fetch_greeting ("Ada")
    print ("%s", message)
    loop.quit ()

init
    var loop = new MainLoop ()
    run_demo.begin (loop)
    loop.run ()
