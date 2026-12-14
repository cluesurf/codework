// Gradle Groovy DSL manifest (settings.gradle: rootProject.name = 'hello-demo')
// Build with: gradle build
// Scripts can also resolve Maven artifacts inline via Grape (@Grab).

String projectName = 'hello-demo'
assert projectName == 'hello-demo'
println "${projectName} ready"
