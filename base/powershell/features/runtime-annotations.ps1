class RouteAttribute : System.Attribute {
    [string]$Path

    RouteAttribute([string]$path) {
        $this.Path = $path
    }
}

class ServiceEndpoints {
    [Route('/health')]
    [string] HealthCheck() {
        return 'ok'
    }
}

$method = [ServiceEndpoints].GetMethod('HealthCheck')
$route = $method.GetCustomAttributes([RouteAttribute], $false) | Select-Object -First 1
$route.Path
