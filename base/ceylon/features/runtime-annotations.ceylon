import ceylon.language.meta { optionalAnnotation }
import ceylon.language.meta.declaration { FunctionDeclaration }

shared final annotation class RouteAnnotation(shared String path)
        satisfies OptionalAnnotation<RouteAnnotation, FunctionDeclaration> {}

shared annotation RouteAnnotation route(String path) => RouteAnnotation(path);

route("/health")
shared String healthCheck() => "ok";

shared void run() {
    RouteAnnotation? metadata = optionalAnnotation(`RouteAnnotation`, `function healthCheck`);
    print(metadata?.path else "none");
}
