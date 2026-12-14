use fmt;

export type verified = void;
export type unverified = !void;

export type token = struct {
	id: int,
	state: (verified | unverified),
};

export fn verify_token(tok: token) (int | unverified) = {
	match (tok.state) {
	case verified =>
		return tok.id;
	case unverified =>
		return unverified;
	};
};

export fn main() void = {
	const tok = token { id = 7, state = void };
	assert(size(verified) == 0);
	assert(verify_token(tok)! == 7);
	fmt::printfln("size={} id={}", size(verified), verify_token(tok)!)!;
};
