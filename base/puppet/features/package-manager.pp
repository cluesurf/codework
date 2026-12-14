# Module manifest for `pdk build` / `puppet module build` (package: hello-demo)
class hello_demo (
  String $recipient = 'Ada',
) {
  notify { 'hello-demo-greeting':
    message => "Hello, ${recipient}!",
  }
}
