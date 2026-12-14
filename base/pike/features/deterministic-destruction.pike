array(string) events = ({});

class ScopeGuard {
    string name;
    protected void create(string guard_name) { name = guard_name; }
    protected void destroy(int reason) { events += ({ "drop:" + name }); }
}

void run_inner() {
    ScopeGuard inner = ScopeGuard("inner");
    write("active=%s\n", inner->name);
}

void run_outer() {
    ScopeGuard outer = ScopeGuard("outer");
    run_inner();
    write("active=%s\n", outer->name);
}

int main() {
    run_outer();
    write("%O\n", events);
    return 0;
}
