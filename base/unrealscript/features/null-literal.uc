class UserProfile extends Object;

var string Nickname;

function string DisplayName(UserProfile Profile) {
    if (Profile == none) {
        return "guest";
    }
    return Profile.Nickname;
}

function string DefaultGuest() {
    local UserProfile Missing;
    Missing = none;
    return DisplayName(Missing);
}
