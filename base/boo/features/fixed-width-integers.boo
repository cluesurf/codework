import System.Runtime.InteropServices

small as sbyte = 127
port as ushort = 65535
counter as long = 1000000000000L

print("sbyte: value=$(small), bytes=$(Marshal.SizeOf(typeof(sbyte)))")   # 127, 1
print("ushort: value=$(port), bytes=$(Marshal.SizeOf(typeof(ushort)))")  # 65535, 2
print("long: value=$(counter), bytes=$(Marshal.SizeOf(typeof(long)))")   # 1000000000000, 8
