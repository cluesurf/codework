// Extended attributes attach exposure, security, and binding metadata
[Exposed=(Window, Worker)]
interface RouteMetadata {
  readonly attribute USVString path;
};

[Exposed=(Window, Worker), SecureContext]
interface HealthEndpoint {
  [SameObject] readonly attribute RouteMetadata route;
  Promise<DOMString> healthCheck();
};
