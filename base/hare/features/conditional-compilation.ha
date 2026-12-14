// Hare selects platform code via filename build tags instead of macros:
//   platform+windows.ha  -> compiled with: hare build -T +windows
//   platform-windows.ha  -> compiled on Unix targets by default
use fmt;

// Active definition in platform-windows.ha (Unix targets):
export fn platform_sep() str = "/";

// Alternate file platform+windows.ha compiled only when +windows is set:
// export fn platform_sep() str = "\\";

export fn main() void = {
	assert(platform_sep() == "/");
	fmt::println(platform_sep())!;
};
