--!strict
-- Luau provides a native 32-bit float SIMD `vector` type
-- (3 lanes in default builds; 4 lanes when compiled with LUA_VECTOR_SIZE=4).
type Float4 = {
  xyz: vector,
  w: number,
}

local function f32x4(x: number, y: number, z: number, w: number): Float4
  return { xyz = vector.create(x, y, z), w = w }
end

local function addFloat4(left: Float4, right: Float4): Float4
  return { xyz = left.xyz + right.xyz, w = left.w + right.w }
end

local sum = addFloat4(f32x4(1, 2, 3, 4), f32x4(5, 6, 7, 8))
assert(sum.xyz.x == 6 and sum.xyz.y == 8 and sum.xyz.z == 10 and sum.w == 12)
print(sum.xyz.x, sum.xyz.y, sum.xyz.z, sum.w)
