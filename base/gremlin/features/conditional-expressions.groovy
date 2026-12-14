final int temp = 22
final String tier = temp >= 30 ? 'hot' : (temp >= 15 ? 'mild' : 'cold')

assert tier == 'mild'
