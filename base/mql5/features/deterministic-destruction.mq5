string dropLog = "";

class ScopeGuard {
private:
   string label;
public:
   ScopeGuard(string name) : label(name) {}
   ~ScopeGuard() {
      if (StringLen(dropLog) > 0) dropLog += ",";
      dropLog += "drop:" + label;
   }
};

void OnStart() {
   {
      ScopeGuard outer("outer");
      {
         ScopeGuard inner("inner");
      }
   }
   Print(dropLog);
}
