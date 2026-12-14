re 0.1 compact
// CLI harness for 08-image-processing in Revia.

unit @image_processing_cli

import @image_processing from "./code.re"

cap @args: process.args@0.1.0
cap @fs_read: fs.read@0.1.0
cap @fs_write: fs.write@0.1.0
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %argv = @args.list()
  %input_path = match list.get_opt(%argv, 1) { ok(%p) => %p  err(_) => return process.exit(1) }
  %output_path = match list.get_opt(%argv, 2) { ok(%p) => %p  err(_) => return process.exit(1) }
  %out_width = match list.get_opt(%argv, 3) { ok(%s) => match int.parse(%s) { ok(%n) => %n  err(_) => return process.exit(1) }  err(_) => return process.exit(1) }
  %out_height = match list.get_opt(%argv, 4) { ok(%s) => match int.parse(%s) { ok(%n) => %n  err(_) => return process.exit(1) }  err(_) => return process.exit(1) }

  %raw = match @fs_read.read_bytes(%input_path) {
    ok(%b) => %b
    err(_) => return process.exit(1)
  }

  %result = @image_processing.process_image(%raw, %out_width, %out_height)
  %wrote = @fs_write.write_bytes(%output_path, %result.pgm_bytes)
  match %wrote {
    ok(_) => {}
    err(_) => return process.exit(1)
  }

  %line = text.format(
    "dimensions {}x{} min {} max {} mean {:.4} sum {}\n",
    %result.width,
    %result.height,
    %result.minimum_byte,
    %result.maximum_byte,
    %result.mean,
    %result.sum
  )
  %printed = @stdout.write(%line)
  return match %printed {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
