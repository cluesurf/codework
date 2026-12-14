module RegexDemo

bool isSemver(str text) = /^[0-9]+\.[0-9]+\.[0-9]+$/ := text;

tuple[bool, bool] checkVersions() {
    return <isSemver("1.4.2"), isSemver("v1.4")>;
}
