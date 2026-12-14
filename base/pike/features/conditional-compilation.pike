string platform_sep() {
#ifdef __NT__
    return "\\";
#else
    return "/";
#endif
}

int main() {
    write("%s\n", platform_sep());
    return 0;
}
