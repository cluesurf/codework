@new external makeFloat64Array: int => array<float> = "Float64Array"
@new external makeUint8Array: int => array<int> = "Uint8Array"

type imageSummary = {
  pixels: array<int>,
  minimumPixel: int,
  maximumPixel: int,
  meanPixel: float,
  pixelSum: int,
}

let clampIndex = (value: int, maximum: int): int =>
  value < 0 ? 0 : value > maximum ? maximum : value

let processPpmBytes = (bytes: array<int>, outWidth: int, outHeight: int): imageSummary => {
  let length = Array.length(bytes)
  let offset = ref(0)
  let headerTokens = []

  while Array.length(headerTokens) < 4 && offset.contents < length {
    let current = bytes->Array.getUnsafe(offset.contents)
    if current == 35 {
      while offset.contents < length && bytes->Array.getUnsafe(offset.contents) != 10 {
        offset := offset.contents + 1
      }
      offset := offset.contents + 1
    } else if current == 32 || current == 9 || current == 10 || current == 13 {
      offset := offset.contents + 1
    } else {
      let token = ref("")
      while offset.contents < length {
        let ch = bytes->Array.getUnsafe(offset.contents)
        if ch == 32 || ch == 9 || ch == 10 || ch == 13 || ch == 35 {
          break
        }
        token := token.contents ++ String.fromCharCode(ch)
        offset := offset.contents + 1
      }
      headerTokens->Array.push(token.contents)
    }
  }
  if offset.contents < length {
    offset := offset.contents + 1
  }

  let inWidth = headerTokens->Array.getUnsafe(1)->Int.fromString->Option.getOrThrow
  let inHeight = headerTokens->Array.getUnsafe(2)->Int.fromString->Option.getOrThrow
  let gray = makeFloat64Array(inWidth * inHeight)
  for index in 0 to inWidth * inHeight - 1 {
    let base = offset.contents + index * 3
    let r = Float.fromInt(bytes->Array.getUnsafe(base))
    let g = Float.fromInt(bytes->Array.getUnsafe(base + 1))
    let b = Float.fromInt(bytes->Array.getUnsafe(base + 2))
    gray->Array.setUnsafe(index, 0.299 *. r +. 0.587 *. g +. 0.114 *. b)
  }

  let resized = makeFloat64Array(outWidth * outHeight)
  for dy in 0 to outHeight - 1 {
    let sy =
      outHeight > 1
        ? Float.fromInt(dy) *. Float.fromInt(inHeight - 1) /. Float.fromInt(outHeight - 1)
        : 0.0
    let y0 = Math.floor(sy)->Float.toInt
    let y1 = clampIndex(y0 + 1, inHeight - 1)
    let fy = sy -. Float.fromInt(y0)
    for dx in 0 to outWidth - 1 {
      let sx =
        outWidth > 1
          ? Float.fromInt(dx) *. Float.fromInt(inWidth - 1) /. Float.fromInt(outWidth - 1)
          : 0.0
      let x0 = Math.floor(sx)->Float.toInt
      let x1 = clampIndex(x0 + 1, inWidth - 1)
      let fx = sx -. Float.fromInt(x0)
      let top =
        gray->Array.getUnsafe(y0 * inWidth + x0) *. (1.0 -. fx) +.
        gray->Array.getUnsafe(y0 * inWidth + x1) *. fx
      let bottom =
        gray->Array.getUnsafe(y1 * inWidth + x0) *. (1.0 -. fx) +.
        gray->Array.getUnsafe(y1 * inWidth + x1) *. fx
      resized->Array.setUnsafe(dy * outWidth + dx, top *. (1.0 -. fy) +. bottom *. fy)
    }
  }

  let weights = [1.0, 4.0, 6.0, 4.0, 1.0]
  let blurred = makeFloat64Array(outWidth * outHeight)
  for row in 0 to outHeight - 1 {
    for column in 0 to outWidth - 1 {
      let total = ref(0.0)
      for ky in -2 to 2 {
        let sy = clampIndex(row + ky, outHeight - 1)
        let wy = weights->Array.getUnsafe(ky + 2)
        for kx in -2 to 2 {
          let sx = clampIndex(column + kx, outWidth - 1)
          total :=
            total.contents +.
            resized->Array.getUnsafe(sy * outWidth + sx) *. wy *. weights->Array.getUnsafe(kx + 2)
        }
      }
      blurred->Array.setUnsafe(row * outWidth + column, total.contents /. 256.0)
    }
  }

  let magnitude = makeFloat64Array(outWidth * outHeight)
  let minMag = ref(1e30)
  let maxMag = ref(-1e30)
  for row in 0 to outHeight - 1 {
    let yUp = clampIndex(row - 1, outHeight - 1)
    let yDown = clampIndex(row + 1, outHeight - 1)
    for column in 0 to outWidth - 1 {
      let xLeft = clampIndex(column - 1, outWidth - 1)
      let xRight = clampIndex(column + 1, outWidth - 1)
      let gx =
        -.(blurred->Array.getUnsafe(yUp * outWidth + xLeft)) +.
        blurred->Array.getUnsafe(yUp * outWidth + xRight) -.
        2.0 *. blurred->Array.getUnsafe(row * outWidth + xLeft) +.
        2.0 *. blurred->Array.getUnsafe(row * outWidth + xRight) -.
        blurred->Array.getUnsafe(yDown * outWidth + xLeft) +.
        blurred->Array.getUnsafe(yDown * outWidth + xRight)
      let gy =
        -.(blurred->Array.getUnsafe(yUp * outWidth + xLeft)) -.
        2.0 *. blurred->Array.getUnsafe(yUp * outWidth + column) -.
        blurred->Array.getUnsafe(yUp * outWidth + xRight) +.
        blurred->Array.getUnsafe(yDown * outWidth + xLeft) +.
        2.0 *. blurred->Array.getUnsafe(yDown * outWidth + column) +.
        blurred->Array.getUnsafe(yDown * outWidth + xRight)
      let mag = Math.sqrt(gx *. gx +. gy *. gy)
      magnitude->Array.setUnsafe(row * outWidth + column, mag)
      if mag < minMag.contents {
        minMag := mag
      }
      if mag > maxMag.contents {
        maxMag := mag
      }
    }
  }

  let pixels = makeUint8Array(outWidth * outHeight)
  let minPixel = ref(255)
  let maxPixel = ref(0)
  let pixelSum = ref(0)
  let span = maxMag.contents -. minMag.contents
  for index in 0 to outWidth * outHeight - 1 {
    let pixel = if span < 1e-12 {
      0
    } else {
      clampIndex(
        Math.floor((magnitude->Array.getUnsafe(index) -. minMag.contents) *. 255.0 /. span +. 0.5)
        ->Float.toInt,
        255,
      )
    }
    pixels->Array.setUnsafe(index, pixel)
    if pixel < minPixel.contents {
      minPixel := pixel
    }
    if pixel > maxPixel.contents {
      maxPixel := pixel
    }
    pixelSum := pixelSum.contents + pixel
  }

  {
    pixels,
    minimumPixel: minPixel.contents,
    maximumPixel: maxPixel.contents,
    meanPixel: Float.fromInt(pixelSum.contents) /. Float.fromInt(outWidth * outHeight),
    pixelSum: pixelSum.contents,
  }
}
