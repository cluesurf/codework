NB. JAL (J Addons Library) manifests declare metadata built and installed via pacman:
NB.   load 'pacman'
NB.   'install' jpkg 'hello-demo'
cocurrent 'hellodemo'
CAPTION =: 'hello-demo'
DESCRIPTION =: 'Minimal J package manifest demo'
VERSION =: '1.0.0'
RELEASE =: 'j904'
FILES =: 'hello-demo.ijs'
greet =: 3 : '''Hello from '' , CAPTION'

cocurrent 'base'
msg =: greet_hellodemo_ ''
ok =: msg -: 'Hello from hello-demo'
