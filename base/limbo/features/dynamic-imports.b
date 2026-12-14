Formatter: module {
    render: fn(x: string): string;
};

format_value(kind: string, x: string): string {
    path := "./yaml.dis";
    if (kind == "json") {
        path = "./json.dis";
    }
    mod := load Formatter path;
    return mod->render(x);
}
