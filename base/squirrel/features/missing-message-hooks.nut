class DynamicProxy {
    function _get(methodName) {
        return function(...) {
            local joined = "";
            for (local i = 0; i < vargv.len(); i++) {
                joined += (i > 0 ? "," : "") + vargv[i];
            }
            return "called:" + methodName + "(" + joined + ")";
        };
    }
}

local proxy = DynamicProxy();
print(proxy.fetchUser(42) + "\n");
