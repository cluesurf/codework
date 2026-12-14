use fmt;

export fn http_label(code: int) str = {
	switch (code) {
	case 200 =>
		return "ok";
	case 404 =>
		return "not_found";
	case 500 =>
		return "server_error";
	case =>
		return "other";
	};
};

export fn main() void = {
	assert(http_label(200) == "ok");
	assert(http_label(404) == "not_found");
	assert(http_label(418) == "other");
	fmt::printfln("{} {} {}", http_label(200), http_label(404), http_label(418))!;
};
