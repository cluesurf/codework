from "code.qs" import process_image, format_fixed4

arguments = args()
input_path = arguments[1]
output_path = arguments[2]
output_width = int(arguments[3])
output_height = int(arguments[4])

raw = read_bytes(input_path)
result = process_image(raw, output_width, output_height)
write_bytes(output_path, result["pgm_bytes"])

print(
    "dimensions "
    + str(output_width)
    + "x"
    + str(output_height)
    + " min "
    + str(result["min"])
    + " max "
    + str(result["max"])
    + " mean "
    + format_fixed4(result["mean"])
    + " sum "
    + str(result["sum"])
)
