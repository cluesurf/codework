:- object(hello_demo_pack, implements(pack_protocol)).

    name('hello-demo').
    description('Minimal Logtalk pack manifest.').
    license('Apache-2.0').
    home('https://example.com/hello-demo').
    version(1:0:0, development, 'https://example.com/hello-demo-1.0.0.tgz', sha256 - '0', [], all).

:- end_object.
