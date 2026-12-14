local tid = cudalib.nvvm_read_ptx_sreg_tid_x
local ctaid = cudalib.nvvm_read_ptx_sreg_ctaid_x
local ntid = cudalib.nvvm_read_ptx_sreg_ntid_x

terra scaleArray(data : &float, factor : float)
    var globalId = ctaid() * ntid() + tid()
    data[globalId] = data[globalId] * factor
end

local kernels = terralib.cudacompile({ scaleArray = scaleArray })

terra launch(devData : &float)
    var params = terralib.CUDAParams { 2, 1, 1, 4, 1, 1, 0, nil }
    kernels.scaleArray(&params, devData, 3.0f)
end
