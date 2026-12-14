# PackageInfo.g manifest for GAP's built-in PackageManager
SetPackageInfo(rec(
    PackageName := "hello-demo",
    Version := "0.1.0",
    AvailabilityTest := ReturnTrue
));

# LoadPackage("PackageManager");
# InstallPackage("./hello-demo");
