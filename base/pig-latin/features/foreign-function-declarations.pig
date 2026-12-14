-- Register external JVM/JNI library exposing libc abs(int32) as a UDF
REGISTER 'lib/native-math.jar';
DEFINE c_abs com.example.ffi.LibcAbs();

seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);
results = FOREACH seed GENERATE
    c_abs(-42) AS abs_neg,
    c_abs(17) AS abs_pos;

-- Returns (42, 17) across the foreign function boundary
DUMP results;
