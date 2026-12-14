module Test

open System
open System.Globalization
open System.IO

[<EntryPoint>]
let main argv =
    if argv.Length < 4 then
        Console.Error.WriteLine("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
        1
    else
        let inputPath = argv.[0]
        let outputPath = argv.[1]
        let outW = Int32.Parse(argv.[2], CultureInfo.InvariantCulture)
        let outH = Int32.Parse(argv.[3], CultureInfo.InvariantCulture)
        let workers =
            if argv.Length >= 5 then
                max 1 (Int32.Parse(argv.[4], CultureInfo.InvariantCulture))
            else
                1

        let raw = File.ReadAllBytes(inputPath)
        let out = Code.processImage raw outW outH workers
        File.WriteAllBytes(outputPath, out.PgmBytes)

        Console.WriteLine(
            sprintf "dimensions %dx%d min %d max %d mean %s sum %d"
                outW outH out.MinByte out.MaxByte (out.Mean.ToString("F4", CultureInfo.InvariantCulture)) out.PixelSum)
        0
