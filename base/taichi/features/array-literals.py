import taichi as ti

ti.init(arch=ti.cpu)
primes = [2, 3, 5, 7, 11]
result = (len(primes), primes[0], primes[-1])
print(result)
