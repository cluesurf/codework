%language "c++"
%code requires {
#include <string>
#include <vector>
struct ScopeGuard {
    std::string name;
    std::vector<std::string> *log;
    ~ScopeGuard() { log->push_back("drop:" + name); }
};
}
%token RUN
%%
start : RUN {
    std::vector<std::string> log;
    { ScopeGuard outer{"outer", &log}; ScopeGuard inner{"inner", &log}; }
} ;
%%
