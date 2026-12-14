// Power Fx has no async/await keywords; the runtime awaits async connectors
// implicitly, and Concurrent() fans out independent async calls in parallel
fetchGreeting(name: Text): Text = {
    Concurrent(
        Set(greetingPrefix, "Hello"),
        Set(greetingTarget, name)
    );
    $"{greetingPrefix}, {greetingTarget}!"
};

// Calling fetchGreeting("Ada") resolves to "Hello, Ada!" without manual await
