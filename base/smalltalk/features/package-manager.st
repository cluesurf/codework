"Build and install a GNU Smalltalk package via gst-package package.xml,
or load a Pharo Metacello baseline with Metacello new baseline: 'HelloDemo'; load."
Object subclass: HelloDemoPackage [
    HelloDemoPackage class >> manifestXml [
        ^'<package>
  <name>hello-demo</name>
  <file>hello-demo.st</file>
</package>'
    ]
]

Eval [
    PackageLoader refresh.
    Transcript show: HelloDemoPackage manifestXml; cr.
]
