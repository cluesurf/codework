# UEFN compiles Verse modules into portable Verse VM bytecode
# loaded and verified by the managed Verse runtime.
using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/Diagnostics }

hello_device := class(creative_device):
    Hello() : string =
        "Hello, Ada!"

    OnBegin<override>()<suspends> : void =
        Print(Hello())
