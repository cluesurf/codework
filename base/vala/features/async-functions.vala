// Compile with: valac --pkg gio-2.0 async-functions.vala
async string fetch_step (string name) {
    Idle.add (fetch_step.callback);
    yield;
    return @"Hello, $name!";
}

async string fetch_greeting (string name) {
    return yield fetch_step (name);
}

void main () {
    var loop = new MainLoop ();
    fetch_greeting.begin ("Ada", (source, async_result) => {
        string message = fetch_greeting.end (async_result);
        print ("%s\n", message);
        loop.quit ();
    });
    loop.run ();
}
