using { /Verse.org/Simulation }

FetchGreeting(Name : string)<suspends> : string =
    Sleep(0.01)
    "Hello, {Name}!"

RunAsyncGreeting()<suspends> : string =
    FetchGreeting("Ada")
