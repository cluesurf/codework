array<string> guardLog;

class ScopeGuard {
    string name;
    ScopeGuard(const string &in name) { this.name = name; }
    ~ScopeGuard() { guardLog.insertLast("drop:" + name); }
}

void main() {
    {
        ScopeGuard outer("outer");
        {
            ScopeGuard inner("inner");
        }
    }
    print(guardLog[0] + "," + guardLog[1] + "\n");
}
