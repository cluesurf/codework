using System.Globalization;

if (args.Length < 4)
{
    Console.Error.WriteLine("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
    return 1;
}

string inputPath = args[0];
string outputPath = args[1];
int outW = int.Parse(args[2], CultureInfo.InvariantCulture);
int outH = int.Parse(args[3], CultureInfo.InvariantCulture);

byte[] raw = File.ReadAllBytes(inputPath);
ImageOutput outImg = Code.ProcessImage(raw, outW, outH);
File.WriteAllBytes(outputPath, outImg.PgmBytes);

Console.WriteLine(
    $"dimensions {outW}x{outH} min {outImg.MinByte} max {outImg.MaxByte} mean {outImg.Mean.ToString("F4", CultureInfo.InvariantCulture)} sum {outImg.PixelSum}"
);
return 0;
