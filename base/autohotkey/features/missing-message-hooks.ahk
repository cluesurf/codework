#Requires AutoHotkey v2.0

class DynamicProxy {
    __Call(methodName, params) {
        joined := ""
        for index, arg in params {
            joined .= (index > 1 ? ", " : "") arg
        }
        return "called:" methodName "(" joined ")"
    }
}

proxy := DynamicProxy()
result := proxy.fetchUser(42) ; "called:fetchUser(42)"
