// Swift Package Manager manifest (Package.swift) for an Objective-C target:
// let package = Package(
//     name: "hello-demo",
//     targets: [.executableTarget(name: "hello-demo", path: "Sources")]
// )
// Build with: swift build && swift run
#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        printf("hello-demo\n");
    }
    return 0;
}
