using CUDA

function scale_array!(data, factor)
    index = (blockIdx().x - 1) * blockDim().x + threadIdx().x
    if index <= length(data)
        data[index] *= factor
    end
    return nothing
end

device_data = CuArray(Int32[1, 2, 3, 4, 5, 6, 7, 8])
@cuda blocks = 2 threads = 4 scale_array!(device_data, Int32(3))
println("scaled -> ", Array(device_data))
