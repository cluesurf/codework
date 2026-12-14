vim9script

const temp = 22
final tier = temp >= 30 ? 'hot' : temp >= 15 ? 'mild' : 'cold'
echo tier
