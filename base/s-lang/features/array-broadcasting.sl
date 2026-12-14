% Broadcast a 1D row bias vector across every row of a 2x2 matrix
variable matrix = _reshape([1, 2, 3, 4], [2, 2]);
variable bias = [10, 20];
variable dims = array_shape(matrix);
variable out = Int_Type[dims[0], dims[1]];
variable row;

for (row = 0; row < dims[0]; row++)
{
   out[row, *] = matrix[row, *] + bias;
}

vmessage("row 0 = [%d, %d]", out[0, 0], out[0, 1]);
vmessage("row 1 = [%d, %d]", out[1, 0], out[1, 1]);
