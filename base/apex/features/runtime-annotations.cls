@RestResource(urlMapping='/health')
global with sharing class HealthEndpoint {
    @HttpGet
    global static String healthCheck() {
        // Runtime REST router exposes the matched annotation path via RestContext
        return RestContext.request != null ? RestContext.request.requestURI : '/health';
    }
}
