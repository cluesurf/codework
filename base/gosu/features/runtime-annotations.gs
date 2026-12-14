uses gw.lang.IAnnotation

class Route implements IAnnotation {
  var _path : String as readonly Path

  construct(path : String) {
    _path = path
  }
}

class Api {
  @Route("/health")
  function healthCheck() : String {
    return "ok"
  }
}

var method = Api.Type.TypeInfo.getMethod("healthCheck")
var route = method.getAnnotation(Route).Instance as Route
print(route.Path)
