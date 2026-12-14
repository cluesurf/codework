function display_name(nickname) {
    if (is_undefined(nickname)) {
        return "guest";
    }
    return nickname;
}

var nickname = undefined;
var label = display_name(nickname);
