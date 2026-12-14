// Minimal ATOMS toolbox manifest for Scilab's built-in package manager
desc = [
    "Toolbox: hello-demo"
    "Title: Hello Demo"
    "Version: 1.0.0"
    "Summary: Minimal Scilab ATOMS package"
];
mputl(desc, TMPDIR + "/DESCRIPTION");
tbx_make(TMPDIR);
// Install and load published packages via atomsInstall("hello-demo"); atomsLoad("hello-demo");
